-- Larks Records — esquema del catálogo.
-- Correr una sola vez en el SQL Editor del proyecto de Supabase.

create table if not exists records (
  id bigint generated always as identity primary key,
  artist text not null,
  album text not null,
  price numeric not null,
  -- Precio de lista antes de la oferta. Si esta definido y es mayor a price, el disco
  -- esta en oferta: se muestra tachado y aparece en el filtro "En oferta".
  original_price numeric,
  condition text not null check (condition in ('Nuevo', 'Usado')),
  -- Grado de estado para usados (NM, EX, VG+, etc.). Solo aplica cuando condition = 'Usado'.
  condition_grade text,
  genre text not null,
  -- Estilos más específicos dentro del género (ej. "Post Punk", "Krautrock").
  subgenres text[],
  year integer not null,
  description text not null default '',
  images text[] not null default '{}',
  featured boolean not null default false,
  created_at date not null default current_date,
  -- Cantidad de vinilos que trae la edición. NULL o 1 = simple (no se muestra en la UI).
  disc_count integer,
  stock integer not null default 1,
  pre_order boolean not null default false,
  -- Ya lo conseguimos y está en camino, pero todavía no se puede comprar directo:
  -- se reserva por WhatsApp. A diferencia de pre_order, no hay que encargarlo.
  coming_soon boolean not null default false,
  edition_details jsonb,
  -- Reserva temporal (24hs) al finalizar una compra, para que dos personas no
  -- reserven el mismo disco mientras se confirma el pago. Ver reserve_records().
  reserved_until timestamptz,
  -- Permite recargar el catálogo con upsert (ver seed.sql) en vez de truncate:
  -- así una fila existente se actualiza en el lugar, conservando su id.
  unique (artist, album)
);

-- RLS: cualquiera puede LEER el catálogo (necesario para que la tienda pública funcione),
-- pero nadie puede insertar/editar/borrar con la clave pública (anon). Esas operaciones
-- las hacés vos desde el Table Editor de Supabase, con tu propio login.
alter table records enable row level security;

create policy "Public can read records"
  on records for select
  using (true);

-- Única excepción a "solo lectura": esta función deja que la web reserve por
-- 24 horas todos los discos de un pedido a la vez, sin darle acceso de
-- escritura general a la tabla. Es todo o nada: si cualquiera de los discos
-- pedidos ya no está disponible, no reserva ninguno. Ver
-- supabase/migration_003_reservations.sql y migration_007_extend_reservation_24h.sql
-- para el detalle de por qué está diseñada así.
create or replace function reserve_records(p_record_ids bigint[])
returns table(record_id bigint, reserved boolean)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_unavailable_count integer;
begin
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

grant execute on function reserve_records(bigint[]) to anon;

-- Registro de ventas. Sin policy de lectura pública: invisible para la clave
-- anon del frontend, solo vos la ves desde el Table Editor / SQL Editor con
-- tu propio login. La única escritura posible es a través de create_order().
-- Ver supabase/migration_004_orders.sql para el detalle.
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
  street text,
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
  record_id bigint references records(id) on delete set null,
  artist text not null,
  album text not null,
  unit_price numeric not null,
  -- Foto del costo al momento de la venta (ver record_costs más abajo).
  unit_cost numeric,
  quantity integer not null
);

alter table order_items enable row level security;

-- Costo de cada disco, para calcular ganancia. NO va como columna en
-- records porque esa tabla tiene lectura pública — esta tabla queda sin
-- ninguna policy, invisible para la clave anon, igual que orders.
create table if not exists record_costs (
  record_id bigint primary key references records(id) on delete cascade,
  cost numeric not null,
  updated_at timestamptz not null default now()
);

alter table record_costs enable row level security;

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

grant execute on function create_order(jsonb, jsonb, jsonb) to anon;

-- Ganancia por disco vendido (solo pedidos confirmados). Sin grant a anon:
-- invisible para la clave pública, igual que orders.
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

create or replace view sales_summary as
select
  count(distinct order_id) as confirmed_orders,
  count(*) filter (where unit_cost is null) as items_missing_cost,
  sum(unit_price * quantity) as total_revenue,
  sum(profit) as total_profit
from sales_profit;

-- Automatiza records al cambiar el estado de un pedido en el Table Editor:
-- confirmado resta stock y limpia la reserva, cancelado solo libera la
-- reserva. Ver supabase/migration_006_order_status_automation.sql para el
-- detalle de por qué está diseñado así.
create or replace function sync_records_on_order_status_change()
returns trigger
language plpgsql
as $$
begin
  if new.status = 'confirmado' then
    update records r
    set stock = greatest(r.stock - oi.quantity, 0),
        reserved_until = null
    from order_items oi
    where oi.order_id = new.id
      and oi.record_id = r.id;
  elsif new.status = 'cancelado' then
    update records r
    set reserved_until = null
    from order_items oi
    where oi.order_id = new.id
      and oi.record_id = r.id;
  end if;

  return new;
end;
$$;

create trigger orders_status_change
after update of status on orders
for each row
when (new.status is distinct from old.status)
execute function sync_records_on_order_status_change();
