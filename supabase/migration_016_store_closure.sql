-- Pausar las compras durante un evento (feria, vacaciones...): el catálogo se sigue viendo, pero no se
-- puede reservar ni comprar. Se programa con un rango de fechas y se reabre solo.
--
-- site_settings tiene una única fila (id = 1) con closed_from, closed_until y un mensaje opcional.
-- La web la lee (lectura pública) para mostrar el cartel y bloquear los botones; la base la usa en
-- reserve_records() y create_order() para rechazar pedidos mientras esté cerrada, aunque alguien tenga
-- el sitio abierto desde antes. Sin fechas cargadas la tienda está abierta. Es segura de correr varias veces.
--
-- Para programar un cierre (hora de Argentina), en el SQL Editor:
--   update site_settings
--   set closed_from = '2026-11-07 08:00-03', closed_until = '2026-11-07 20:00-03',
--       message = 'Estamos de feria.'
--   where id = 1;
-- Para cancelarlo:  update site_settings set closed_from = null, closed_until = null where id = 1;

create table if not exists site_settings (
  id integer primary key default 1 check (id = 1),
  closed_from timestamptz,
  closed_until timestamptz,
  message text
);

insert into site_settings (id) values (1) on conflict (id) do nothing;

alter table site_settings enable row level security;

drop policy if exists "Public can read site settings" on site_settings;
create policy "Public can read site settings"
  on site_settings for select
  using (true);

create or replace function store_is_closed()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(
    (select now() >= closed_from and now() < closed_until from site_settings where id = 1),
    false
  );
$$;

grant execute on function store_is_closed() to anon;

-- reserve_records(): mismo cuerpo que migration_007, más el chequeo de cierre.
create or replace function reserve_records(p_record_ids bigint[])
returns table(record_id bigint, reserved boolean)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_unavailable_count integer;
begin
  if store_is_closed() then
    raise exception 'store_closed';
  end if;

  perform 1 from records where id = any(p_record_ids) for update;

  select count(*) into v_unavailable_count
  from records
  where id = any(p_record_ids)
    and not (stock > 0 and (reserved_until is null or reserved_until < now()));

  if v_unavailable_count > 0 then
    return query
    select r.id, (r.stock > 0 and (r.reserved_until is null or r.reserved_until < now()))
    from records r
    where r.id = any(p_record_ids);
    return;
  end if;

  update records
  set reserved_until = now() + interval '24 hours'
  where id = any(p_record_ids);

  return query
  select r.id, true
  from records r
  where r.id = any(p_record_ids);
end;
$$;

-- create_order(): mismo cuerpo que migration_015, más el chequeo de cierre.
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
  if store_is_closed() then
    raise exception 'store_closed';
  end if;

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
    shipping_method, shipping_label, shipping_cost, weight_grams,
    street, locality, province, postal_code, branch_name, branch_code,
    province_code, street_name, street_number, street_floor, street_apartment,
    discos, items,
    subtotal, total
  ) values (
    p_customer->>'name', p_customer->>'phone', p_customer->>'email',
    p_shipping->>'method', p_shipping->>'label', v_shipping_cost, nullif(p_shipping->>'weightGrams', '')::integer,
    p_customer->>'street', p_customer->>'locality', p_customer->>'province', p_customer->>'postalCode',
    p_customer->>'branchName', nullif(p_customer->>'branchCode', ''),
    nullif(p_customer->>'provinceCode', ''), nullif(p_customer->>'streetName', ''), nullif(p_customer->>'streetNumber', ''),
    nullif(p_customer->>'streetFloor', ''), nullif(p_customer->>'streetApartment', ''),
    v_discos, v_items,
    v_subtotal, v_subtotal + v_shipping_cost
  )
  returning id into v_order_id;

  return v_order_id;
end;
$$;

grant execute on function reserve_records(bigint[]) to anon;
grant execute on function create_order(jsonb, jsonb, jsonb) to anon;
