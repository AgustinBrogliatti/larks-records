-- Larks Records — registro de ventas.
-- Correr una sola vez en el SQL Editor.
--
-- A diferencia de "records", estas tablas NO tienen ninguna policy de
-- lectura pública: quedan invisibles para la clave pública (anon) del
-- frontend. Vos las ves igual desde el Table Editor / SQL Editor porque
-- ahí entrás con tu propio login de Supabase, no con la clave anon — RLS
-- solo restringe el acceso vía la API pública.
--
-- La única forma en que el frontend puede escribir acá es a través de
-- create_order(), una función puntual (security definer) que inserta un
-- pedido completo con sus items. No hay ningún otro acceso de escritura.

create table if not exists orders (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  status text not null default 'pendiente' check (status in ('pendiente', 'confirmado', 'cancelado')),
  customer_name text not null,
  customer_phone text not null,
  customer_email text not null,
  shipping_method text not null,
  shipping_label text not null,
  shipping_cost numeric not null default 0,
  locality text,
  province text,
  postal_code text,
  branch_name text,
  subtotal numeric not null,
  total numeric not null
);

alter table orders enable row level security;

create table if not exists order_items (
  id bigint generated always as identity primary key,
  order_id bigint not null references orders(id) on delete cascade,
  -- Sin "on delete cascade": si el disco se borra del catálogo más adelante,
  -- el item de venta se conserva igual (con record_id en null) — es un
  -- registro histórico, no debería desaparecer.
  record_id bigint references records(id) on delete set null,
  artist text not null,
  album text not null,
  unit_price numeric not null,
  quantity integer not null
);

alter table order_items enable row level security;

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
  v_item jsonb;
begin
  select coalesce(sum((item->>'unitPrice')::numeric * (item->>'quantity')::integer), 0)
  into v_subtotal
  from jsonb_array_elements(p_items) as item;

  insert into orders (
    customer_name, customer_phone, customer_email,
    shipping_method, shipping_label, shipping_cost,
    locality, province, postal_code, branch_name,
    subtotal, total
  ) values (
    p_customer->>'name', p_customer->>'phone', p_customer->>'email',
    p_shipping->>'method', p_shipping->>'label', v_shipping_cost,
    p_customer->>'locality', p_customer->>'province', p_customer->>'postalCode', p_customer->>'branchName',
    v_subtotal, v_subtotal + v_shipping_cost
  )
  returning id into v_order_id;

  for v_item in select * from jsonb_array_elements(p_items)
  loop
    insert into order_items (order_id, record_id, artist, album, unit_price, quantity)
    values (
      v_order_id,
      (v_item->>'recordId')::bigint,
      v_item->>'artist',
      v_item->>'album',
      (v_item->>'unitPrice')::numeric,
      (v_item->>'quantity')::integer
    );
  end loop;

  return v_order_id;
end;
$$;

grant execute on function create_order(jsonb, jsonb, jsonb) to anon;
