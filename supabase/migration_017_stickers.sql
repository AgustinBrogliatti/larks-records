-- Larks Records — stock de stickers.
-- Correr una sola vez en el SQL Editor, ANTES de subir la web con los stickers.
--
-- Qué hace:
--   1. Crea la tabla stickers (slug, nombre, stock) con los 30 diseños y el stock que hay hoy de cada uno.
--      Para ajustar el stock a mano: Table Editor > stickers > editá la columna stock.
--   2. create_order() descuenta el stock de los stickers al crear el pedido (incluido el de regalo)
--      y rechaza el pedido con 'sticker_unavailable:<slug>' si no alcanza. Los stickers quedan en
--      orders.items con la clave sticker_slug.
--   3. El trigger de estado de pedidos devuelve los stickers al stock si cancelás el pedido
--      (y los vuelve a descontar si lo sacás de cancelado).
--
-- Para agregar un diseño nuevo: sumá una fila en esta tabla con el mismo slug que usa la web
-- (src/data/stickers.ts). Un diseño que la web conoce pero no tiene fila acá se muestra agotado.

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

-- create_order(): mismo cuerpo que migration_016, más el descuento de stickers.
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

-- Trigger de estado: mismo cuerpo que migration_012, más la devolución de stickers.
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
