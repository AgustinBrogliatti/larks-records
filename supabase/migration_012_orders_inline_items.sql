-- Larks Records — los discos de cada pedido pasan a vivir dentro de orders.
-- Correr una sola vez en el SQL Editor. PASO 1 de 2: no borra nada.
--
-- Hasta ahora los discos de un pedido estaban en otra tabla (order_items) y
-- para saber qué compró alguien había que cruzar las dos. Ahora orders tiene:
--
--   discos  texto legible, para leer directo en el Table Editor
--           ("Can - Soundtracks + The Cure - Faith (x2)").
--   items   jsonb con el detalle (record_id, artist, album, unit_price,
--           quantity). Lo usa el trigger de stock; no hace falta tocarlo.
--
-- Esta migración:
--   1. agrega las dos columnas y las completa para los pedidos que ya existen
--      (copiando desde order_items);
--   2. reescribe create_order() para que guarde los discos en orders (misma
--      firma, el frontend no cambia) y deje de usar record_costs;
--   3. reescribe el trigger de stock para que lea orders.items.
--
-- order_items y record_costs quedan sin uso pero intactas. Cuando verifiques
-- que orders muestra bien los discos, corré migration_013 para borrarlas.

alter table orders add column if not exists discos text not null default '';
alter table orders add column if not exists items jsonb not null default '[]'::jsonb;

-- Backfill de los pedidos existentes.
update orders o
set items = coalesce((
      select jsonb_agg(
               jsonb_build_object(
                 'record_id', oi.record_id,
                 'artist', oi.artist,
                 'album', oi.album,
                 'unit_price', oi.unit_price,
                 'quantity', oi.quantity
               )
               order by oi.id
             )
      from order_items oi
      where oi.order_id = o.id
    ), '[]'::jsonb),
    discos = coalesce((
      select string_agg(
               oi.artist || ' - ' || oi.album
                 || case when oi.quantity > 1 then ' (x' || oi.quantity || ')' else '' end,
               ' + '
               order by oi.id
             )
      from order_items oi
      where oi.order_id = o.id
    ), '');

create or replace function create_order(p_customer jsonb, p_shipping jsonb, p_items jsonb)
returns bigint
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order_id bigint;
  v_subtotal numeric := 0;
  v_shipping_cost numeric := coalesce((p_shipping->>'cost')::numeric, 0);
  v_items jsonb;
  v_discos text;
begin
  select coalesce(sum((item->>'unitPrice')::numeric * (item->>'quantity')::integer), 0)
  into v_subtotal
  from jsonb_array_elements(p_items) as item;

  select
    coalesce(jsonb_agg(
      jsonb_build_object(
        'record_id', (t.item->>'recordId')::bigint,
        'artist', t.item->>'artist',
        'album', t.item->>'album',
        'unit_price', (t.item->>'unitPrice')::numeric,
        'quantity', (t.item->>'quantity')::integer
      ) order by t.n
    ), '[]'::jsonb),
    coalesce(string_agg(
      (t.item->>'artist') || ' - ' || (t.item->>'album')
        || case when (t.item->>'quantity')::integer > 1
                then ' (x' || (t.item->>'quantity') || ')' else '' end,
      ' + ' order by t.n
    ), '')
  into v_items, v_discos
  from jsonb_array_elements(p_items) with ordinality as t(item, n);

  insert into orders (
    customer_name, customer_phone, customer_email,
    shipping_method, shipping_label, shipping_cost,
    street, locality, province, postal_code, branch_name,
    discos, items,
    subtotal, total
  ) values (
    p_customer->>'name', p_customer->>'phone', p_customer->>'email',
    p_shipping->>'method', p_shipping->>'label', v_shipping_cost,
    p_customer->>'street', p_customer->>'locality', p_customer->>'province', p_customer->>'postalCode', p_customer->>'branchName',
    v_discos, v_items,
    v_subtotal, v_subtotal + v_shipping_cost
  )
  returning id into v_order_id;

  return v_order_id;
end;
$$;

grant execute on function create_order(jsonb, jsonb, jsonb) to anon;

-- Mismo comportamiento que migration_006, pero leyendo orders.items en vez de
-- order_items: confirmado resta stock y limpia la reserva; cancelado solo
-- libera la reserva.
create or replace function sync_records_on_order_status_change()
returns trigger
language plpgsql
as $$
begin
  if new.status = 'confirmado' then
    update records r
    set stock = greatest(r.stock - i.quantity, 0),
        reserved_until = null
    from jsonb_to_recordset(new.items) as i(record_id bigint, quantity integer)
    where i.record_id = r.id;
  elsif new.status = 'cancelado' then
    update records r
    set reserved_until = null
    from jsonb_to_recordset(new.items) as i(record_id bigint, quantity integer)
    where i.record_id = r.id;
  end if;

  return new;
end;
$$;

-- Chequeo: tiene que devolver 0 filas. Si aparece alguna, ese pedido tenía
-- discos en order_items que no pasaron a orders — no corras la migración 013.
select o.id, o.customer_name
from orders o
where (select count(*) from order_items oi where oi.order_id = o.id)
      <> jsonb_array_length(o.items);
