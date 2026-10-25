-- Buscador de sucursales de Correo Argentino en el checkout.
--
-- 1. correo_agencies: caché de las sucursales por provincia. La llena y la lee solo la
--    Edge Function `correo-argentino` (con la service role key). Sin policies, así que
--    la clave anon del frontend no puede leerla ni escribirla.
-- 2. orders.branch_code: código de la sucursal elegida (por ejemplo B0200), para poder
--    cargar el envío en MiCorreo sin buscar la sucursal a mano.
-- 3. create_order() guarda ese código. Es el mismo cuerpo de migration_012 + branch_code.
--
-- Es seguro correrla más de una vez.

create table if not exists correo_agencies (
  province_code text primary key,
  agencies jsonb not null,
  updated_at timestamptz not null default now()
);

alter table correo_agencies enable row level security;

alter table orders add column if not exists branch_code text;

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
    street, locality, province, postal_code, branch_name, branch_code,
    discos, items,
    subtotal, total
  ) values (
    p_customer->>'name', p_customer->>'phone', p_customer->>'email',
    p_shipping->>'method', p_shipping->>'label', v_shipping_cost,
    p_customer->>'street', p_customer->>'locality', p_customer->>'province', p_customer->>'postalCode',
    p_customer->>'branchName', nullif(p_customer->>'branchCode', ''),
    v_discos, v_items,
    v_subtotal, v_subtotal + v_shipping_cost
  )
  returning id into v_order_id;

  return v_order_id;
end;
$$;

grant execute on function create_order(jsonb, jsonb, jsonb) to anon;
