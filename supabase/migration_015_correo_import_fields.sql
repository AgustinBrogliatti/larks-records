-- Datos extra del pedido para cargar el envío en MiCorreo (Edge Function `correo-argentino`).
--
-- Hasta ahora la dirección se guardaba en una sola línea (`street`) y la provincia como
-- nombre. MiCorreo pide calle, número, piso y departamento por separado, el código de
-- provincia, el peso y el valor declarado. Los pedidos viejos quedan con estas columnas
-- vacías: esos envíos se siguen cargando a mano.
--
-- correo_status / correo_imported_at / correo_error los escribe la función cuando importa el
-- envío (null = todavía no se intentó; 'importado' o 'error'). Es seguro correrla más de una vez.

alter table orders add column if not exists province_code text;
alter table orders add column if not exists street_name text;
alter table orders add column if not exists street_number text;
alter table orders add column if not exists street_floor text;
alter table orders add column if not exists street_apartment text;
alter table orders add column if not exists weight_grams integer;
alter table orders add column if not exists correo_status text check (correo_status in ('importado', 'error'));
alter table orders add column if not exists correo_imported_at timestamptz;
alter table orders add column if not exists correo_error text;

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

grant execute on function create_order(jsonb, jsonb, jsonb) to anon;
