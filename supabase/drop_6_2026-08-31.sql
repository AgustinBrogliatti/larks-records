-- Larks Records — drop_6: sumo al catálogo los "próximos ingresos" Radiohead -
-- Kid A, The Velvet Underground & Nico y Daft Punk - Homework (ya asegurados,
-- llegan pronto, se reservan por WhatsApp). También sumo Tricky - Different
-- When It's Silent (pedido ya señado por un cliente) y Neu! - Neu! '75
-- (compra personal de Agustín que se exhibe en la tienda); ambos quedan en
-- stock 0 para mostrarse como agotados. Correr en el SQL Editor. Es upsert
-- (matchea por artist+album): no duplica ni afecta a ningún otro disco de
-- la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Radiohead', 'Kid A', 98000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock','IDM','Experimental','Art Rock'], 2000, 'Cuarto álbum de Radiohead, el quiebre hacia la electrónica y el rock experimental que redefinió su sonido en el cambio de milenio. Reedición europea, doble vinilo con funda gatefold y postales incluidas.', ARRAY['/records/radiohead-kid-a/1.jpg'], false, '2026-08-31', 2, 1, false, true, '{"editionYear":2016,"label":"XL Recordings","discogsUrl":"https://www.discogs.com/release/9097173","country":"Europa","barcode":"634904078201","isGatefold":true}'::jsonb),
  ('The Velvet Underground', 'The Velvet Underground & Nico', 79000, 'Nuevo', null, 'Rock', ARRAY['Art Rock','Psychedelic Rock','Experimental'], 1967, 'Disco debut de la Velvet Underground junto a Nico, producido por Andy Warhol, pieza fundacional del rock experimental y el art rock. Esta edición reproduce la icónica tapa de la banana despegable, 180 gramos con funda gatefold, e incluye el bonus track "Chelsea Girls".', ARRAY['/records/velvet-underground-nico/1.jpg'], false, '2026-08-31', null, 1, false, true, '{"editionYear":2008,"label":"Vinyl Lovers","discogsUrl":"https://www.discogs.com/release/1839185","country":"Europa","barcode":"8013252900051","isGatefold":true,"specialEdition":"180 gramos, tapa con banana despegable de Andy Warhol, incluye el bonus track \"Chelsea Girls\""}'::jsonb),
  ('Daft Punk', 'Homework', 88000, 'Nuevo', null, 'Electrónica', ARRAY['House','Techno','Disco','Electro','French House'], 1997, 'Álbum debut de Daft Punk, disco bisagra entre el house francés y la música de baile de los años 90. Reedición en doble vinilo, funda gatefold con logo embossed e inner sleeves impresas a color.', ARRAY['/records/daft-punk-homework/1.jpg'], false, '2026-08-31', 2, 1, false, true, '{"editionYear":2022,"label":"Soma Quality Recordings / ADA","discogsUrl":"https://www.discogs.com/release/22988906","country":"Worldwide","barcode":"190296611926","isGatefold":true,"specialEdition":"Logo \"Daft Punk\" embossed en tapa"}'::jsonb),
  ('Tricky', 'Different When It''s Silent', 94500, 'Nuevo', null, 'Electrónica', ARRAY['Broken Beat','Drum n Bass'], 2026, 'Nuevo álbum de Tricky, con Mitch Sanders como colaborador principal, que retoma el sonido oscuro y atmosférico que lo hizo conocido en los 90 con texturas de broken beat y drum n bass. Edición limitada en vinilo rojo.', ARRAY['/records/tricky-different-when-its-silent/1.jpg'], false, '2026-08-31', null, 0, false, false, '{"editionYear":2026,"label":"False Idols","discogsUrl":"https://www.discogs.com/release/37878957","country":"Alemania","barcode":"4062548143225","vinylColor":"Rojo","specialEdition":"Edición limitada en vinilo rojo"}'::jsonb),
  ('Neu!', 'Neu! ''75', 78000, 'Nuevo', null, 'Rock', ARRAY['Krautrock'], 1975, 'Tercer álbum de Neu!, banda pionera del krautrock alemán, que combina los pulsos motorik de Klaus Dinger y Michael Rother con pasajes más melódicos y atmosféricos. Reedición en picture disc.', ARRAY['/records/neu-75/1.jpg'], false, '2026-08-31', null, 0, false, false, '{"editionYear":2025,"label":"Grönland Records","discogsUrl":"https://www.discogs.com/release/33574644","country":"UK & Europa","barcode":"5061010502095","specialEdition":"Picture disc"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price,
  condition = excluded.condition,
  condition_grade = excluded.condition_grade,
  genre = excluded.genre,
  subgenres = excluded.subgenres,
  year = excluded.year,
  description = excluded.description,
  images = excluded.images,
  featured = excluded.featured,
  disc_count = excluded.disc_count,
  stock = excluded.stock,
  pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon,
  edition_details = excluded.edition_details;

-- Costo de los 3 discos con costo real de proveedor (ver record_costs /
-- migration_009_profit_tracking.sql). Neu! '75 no lleva costo: es una compra
-- personal de Agustín, no de la tienda. Tricky ya está señado por un
-- cliente (Sivlio) pero se carga igual el costo para el cálculo de ganancia.
insert into record_costs (record_id, cost)
select r.id, v.cost
from records r
join (values
  ('Radiohead', 'Kid A', 78232),
  ('The Velvet Underground', 'The Velvet Underground & Nico', 58674),
  ('Daft Punk', 'Homework', 68453),
  ('Tricky', 'Different When It''s Silent', 71764)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();
