-- Larks Records — costo por disco y cálculo de ganancia.
-- Correr una sola vez en el SQL Editor.
--
-- El costo NO va como columna en records: esa tabla tiene lectura pública
-- (el frontend lee todo de ahí con la clave anon), así que cualquiera
-- podría consultar la API y ver cuánto pagaste por cada disco. Va en una
-- tabla aparte, sin ninguna policy — invisible para la clave pública, solo
-- vos la ves desde el Table Editor / SQL Editor con tu propio login.

create table if not exists record_costs (
  record_id bigint primary key references records(id) on delete cascade,
  cost numeric not null,
  updated_at timestamptz not null default now()
);

alter table record_costs enable row level security;

-- Cada order_item guarda una "foto" del costo al momento de la venta (igual
-- que ya hace con unit_price) — así, si corregís el costo de un disco más
-- adelante, no te cambia retroactivamente la ganancia de ventas ya
-- confirmadas.
alter table order_items add column if not exists unit_cost numeric;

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
  v_record_id bigint;
  v_unit_cost numeric;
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
    v_record_id := (v_item->>'recordId')::bigint;
    select cost into v_unit_cost from record_costs where record_id = v_record_id;

    insert into order_items (order_id, record_id, artist, album, unit_price, unit_cost, quantity)
    values (
      v_order_id,
      v_record_id,
      v_item->>'artist',
      v_item->>'album',
      (v_item->>'unitPrice')::numeric,
      v_unit_cost,
      (v_item->>'quantity')::integer
    );
  end loop;

  return v_order_id;
end;
$$;

-- Ganancia por disco vendido (solo pedidos confirmados). Si el order_item es
-- de antes de esta migración (no tiene unit_cost guardado), usa el costo
-- actual en record_costs como respaldo.
create or replace view sales_profit as
select
  oi.id as order_item_id,
  oi.order_id,
  o.created_at,
  oi.artist,
  oi.album,
  oi.quantity,
  oi.unit_price,
  coalesce(oi.unit_cost, rc.cost) as unit_cost,
  oi.quantity * (oi.unit_price - coalesce(oi.unit_cost, rc.cost, 0)) as profit
from order_items oi
join orders o on o.id = oi.order_id
left join record_costs rc on rc.record_id = oi.record_id
where o.status = 'confirmado';

-- Total acumulado. Ojo: unit_cost queda en null (y profit no cuenta ese
-- ítem) si todavía no cargaste el costo de ese disco en record_costs.
create or replace view sales_summary as
select
  count(distinct order_id) as confirmed_orders,
  count(*) filter (where unit_cost is null) as items_missing_cost,
  sum(unit_price * quantity) as total_revenue,
  sum(profit) as total_profit
from sales_profit;

-- No hay ningún grant a anon en record_costs, order_items.unit_cost,
-- sales_profit ni sales_summary — quedan invisibles para la clave pública
-- por diseño, igual que orders.
