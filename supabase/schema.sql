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
-- Pausa de compras durante un evento: una sola fila con el rango de cierre. Ver
-- migration_016_store_closure.sql para cómo programarlo.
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
  -- Código de la sucursal de Correo Argentino elegida (ej. B0200). Ver migration_014_correo_branches.sql.
  branch_code text,
  -- Datos para cargar el envío en MiCorreo (ver migration_015_correo_import_fields.sql).
  province_code text,
  street_name text,
  street_number text,
  street_floor text,
  street_apartment text,
  weight_grams integer,
  correo_status text check (correo_status in ('importado', 'error')),
  correo_imported_at timestamptz,
  correo_error text,
  -- Discos del pedido: texto legible para el Table Editor, y el detalle en jsonb
  -- (lo lee el trigger de stock). Ver migration_012_orders_inline_items.sql.
  discos text not null default '',
  items jsonb not null default '[]'::jsonb,
  subtotal numeric not null,
  total numeric not null
);

alter table orders enable row level security;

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
  v_sticker record;
begin
  if store_is_closed() then
    raise exception 'store_closed';
  end if;

  -- Stickers: se descuentan acá, al crear el pedido, así dos compradores no se llevan la misma
  -- unidad. Si falta stock de alguno, se cancela todo el pedido (la función es una sola transacción).
  for v_sticker in
    select t.item->>'stickerSlug' as slug, sum((t.item->>'quantity')::integer) as qty
    from jsonb_array_elements(p_items) as t(item)
    where t.item->>'stickerSlug' is not null
    group by 1
    order by 1
  loop
    update stickers set stock = stock - v_sticker.qty
    where slug = v_sticker.slug and stock >= v_sticker.qty;
    if not found then
      raise exception 'sticker_unavailable:%', v_sticker.slug;
    end if;
  end loop;

  select coalesce(sum((item->>'unitPrice')::numeric * (item->>'quantity')::integer), 0)
  into v_subtotal
  from jsonb_array_elements(p_items) as item;

  select
    coalesce(jsonb_agg(
      jsonb_build_object(
        'record_id', (t.item->>'recordId')::bigint,
        'sticker_slug', t.item->>'stickerSlug',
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

-- Caché de sucursales de Correo Argentino por provincia. Solo la usa la Edge Function
-- `correo-argentino` (service role); sin policies, la clave anon no la ve. Ver
-- migration_014_correo_branches.sql.
create table if not exists correo_agencies (
  province_code text primary key,
  agencies jsonb not null,
  updated_at timestamptz not null default now()
);

alter table correo_agencies enable row level security;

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

  -- Stickers: ya se descontaron al crear el pedido. Al cancelarlo se devuelven al stock, y si un
  -- pedido cancelado vuelve a pendiente/confirmado se vuelven a descontar.
  if new.status = 'cancelado' then
    update stickers s
    set stock = s.stock + t.qty
    from (
      select i.sticker_slug, sum(i.quantity) as qty
      from jsonb_to_recordset(new.items) as i(sticker_slug text, quantity integer)
      where i.sticker_slug is not null
      group by i.sticker_slug
    ) t
    where s.slug = t.sticker_slug;
  elsif old.status = 'cancelado' then
    update stickers s
    set stock = greatest(s.stock - t.qty, 0)
    from (
      select i.sticker_slug, sum(i.quantity) as qty
      from jsonb_to_recordset(new.items) as i(sticker_slug text, quantity integer)
      where i.sticker_slug is not null
      group by i.sticker_slug
    ) t
    where s.slug = t.sticker_slug;
  end if;

  return new;
end;
$$;

create trigger orders_status_change
after update of status on orders
for each row
when (new.status is distinct from old.status)
execute function sync_records_on_order_status_change();

-- Stock de stickers (ver migration_017_stickers.sql).
create table if not exists stickers (
  slug text primary key,
  name text not null,
  stock integer not null default 0 check (stock >= 0)
);

alter table stickers enable row level security;

drop policy if exists "Public can read stickers" on stickers;
create policy "Public can read stickers"
  on stickers for select
  using (true);

-- Los 30 diseños con el stock de cada uno al 10/11/2026. No pisa el stock si la tabla ya tenía filas.
insert into stickers (slug, name, stock) values
  ('a-tribe-called-quest', 'A Tribe Called Quest', 5),
  ('aphex-twin', 'Aphex Twin', 2),
  ('boards-of-canada', 'Boards of Canada — Trans Canada Highway', 4),
  ('can-ege-bamyasi', 'Can — Ege Bamyasi', 2),
  ('chemical-brothers', 'The Chemical Brothers', 4),
  ('cocteau-twins', 'Cocteau Twins', 3),
  ('daft-punk', 'Daft Punk — Homework', 2),
  ('godspeed-you-black-emperor', 'Godspeed You! Black Emperor — Lift Your Skinny Fists', 2),
  ('gorillaz', 'Gorillaz', 4),
  ('kraftwerk', 'Kraftwerk — Tour de France', 3),
  ('loveless', 'My Bloody Valentine — Loveless', 4),
  ('massive-attack', 'Massive Attack — Blue Lines', 3),
  ('melvins-houdini', 'Melvins — Houdini', 4),
  ('miles-davis-bitches-brew', 'Miles Davis — Bitches Brew', 3),
  ('neu', 'Neu!', 3),
  ('new-order-bizarre-love-triangle', 'New Order — Bizarre Love Triangle', 4),
  ('primal-scream-screamadelica', 'Primal Scream — Screamadelica', 4),
  ('radiohead', 'Radiohead', 3),
  ('slowdive', 'Slowdive', 4),
  ('smashing-pumpkins', 'The Smashing Pumpkins — Mellon Collie', 3),
  ('sonic-youth', 'Sonic Youth', 3),
  ('spiritualized', 'Spiritualized — Ladies and Gentlemen We Are Floating in Space', 4),
  ('stereolab', 'Stereolab', 4),
  ('stereolab-super-45', 'Stereolab — Super 45', 4),
  ('stop-making-sense', 'Talking Heads — Stop Making Sense', 3),
  ('tortoise-tnt', 'Tortoise — TNT', 5),
  ('velvet-underground', 'The Velvet Underground', 3),
  ('velvet-underground-banana', 'The Velvet Underground — Banana', 2),
  ('warp', 'Warp Records', 2),
  ('zappa', 'Frank Zappa', 4)
on conflict (slug) do nothing;
