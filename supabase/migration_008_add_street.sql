-- Larks Records — agrega la calle (con altura, piso, depto) al registro de ventas.
-- Faltaba: para envío a domicilio se pedía localidad, provincia y código
-- postal, pero nunca la calle — imposible entregar así. Correr una sola vez
-- en el SQL Editor.

alter table orders add column if not exists street text;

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
    street, locality, province, postal_code, branch_name,
    subtotal, total
  ) values (
    p_customer->>'name', p_customer->>'phone', p_customer->>'email',
    p_shipping->>'method', p_shipping->>'label', v_shipping_cost,
    p_customer->>'street', p_customer->>'locality', p_customer->>'province', p_customer->>'postalCode', p_customer->>'branchName',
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
