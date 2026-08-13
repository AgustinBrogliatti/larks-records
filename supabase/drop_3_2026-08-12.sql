-- Larks Records — drop_3: 6 discos nuevos + actualizo Can - Tago Mago (precio y 2da foto).
-- Correr en el SQL Editor. Es upsert (matchea por artist+album): no duplica ni afecta
-- a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, edition_details)
values
  ('Can', 'Tago Mago', 98000, 'Nuevo', null, 'Rock', ARRAY['Krautrock','Experimental','Avant-Garde'], 1971, 'Reedición limitada, remasterizada y en vinilo naranja de 2019, del disco emblema del krautrock. Sellado de fábrica.', ARRAY['/records/can-tago-mago/1.jpg','/records/can-tago-mago/2.jpg'], false, '2026-08-04', 2, 1, true, '{"editionYear":2019,"label":"Mute / Spoon Records","vinylColor":"Naranja","specialEdition":"Edición limitada","discogsUrl":"https://www.discogs.com/release/14397640-Can-Tago-Mago","country":"US","barcode":"724596951934"}'::jsonb),
  ('Miles Davis', 'Bitches Brew', 88000, 'Nuevo', null, 'Jazz', ARRAY['Fusion'], 1970, 'Obra maestra del jazz eléctrico, disco bisagra que abrió la puerta al jazz-fusion. Sellado de fábrica.', ARRAY['/records/miles-bitches-brew/1.jpg'], false, '2026-08-12', 2, 1, true, '{"editionYear":2016,"label":"Columbia / Legacy / Sony Music","discogsUrl":"https://www.discogs.com/release/10676630-Miles-Davis-Bitches-Brew","country":"Europe","barcode":"888751119017","isGatefold":true,"specialEdition":"180 gramos"}'::jsonb),
  ('Miles Davis', 'Kind Of Blue', 80000, 'Nuevo', null, 'Jazz', ARRAY['Modal'], 1959, 'El disco de jazz más vendido de la historia, cumbre del jazz modal. Sellado de fábrica.', ARRAY['/records/miles-kind-of-blue/1.jpg'], false, '2026-08-12', null, 1, true, '{"editionYear":2016,"label":"De Agostini / Columbia","discogsUrl":"https://www.discogs.com/release/8011801-Miles-Davis-Kind-Of-Blue","country":"UK","specialEdition":"180 gramos, edición de la colección Jazz At 33⅓ rpm"}'::jsonb),
  ('Miles Davis', 'In A Silent Way', 80000, 'Nuevo', null, 'Jazz', ARRAY['Post Bop','Fusion','Modal'], 1969, 'Disco bisagra entre el jazz acústico y el jazz-fusion eléctrico de Miles Davis. Sellado de fábrica.', ARRAY['/records/miles-silent/1.jpg'], false, '2026-08-12', null, 1, true, '{"editionYear":2015,"label":"Columbia / Legacy","discogsUrl":"https://www.discogs.com/release/7682704-Miles-Davis-In-A-Silent-Way","country":"Worldwide","barcode":"888751119413","specialEdition":"180 gramos"}'::jsonb),
  ('Jamiroquai', 'The Return Of The Space Cowboy', 112000, 'Nuevo', null, 'Funk', ARRAY['Acid Jazz','Funk'], 1994, 'Segundo álbum de Jamiroquai, con "Space Cowboy" y "Half The Man". Sellado de fábrica.', ARRAY['/records/jamiroquai-return/1.jpg'], false, '2026-08-12', 2, 1, true, '{"editionYear":2024,"label":"Sony Music","discogsUrl":"https://www.discogs.com/release/32038208-Jamiroquai-The-Return-Of-The-Space-Cowboy","country":"EU","barcode":"0198028071413","isGatefold":true,"vinylColor":"Gris marmolado (Moon Grey)","specialEdition":"30th Anniversary Edition, edición limitada"}'::jsonb),
  ('Funkadelic', 'Maggot Brain', 92400, 'Nuevo', null, 'Funk', ARRAY['Psychedelic Soul','Funk Rock'], 1971, 'Obra cumbre de Funkadelic, con el legendario solo de guitarra de Eddie Hazel en el tema título. Sellado de fábrica.', ARRAY['/records/funkadelik-maggot-brain/1.jpg'], false, '2026-08-12', null, 1, true, '{"editionYear":2026,"label":"Org Music","country":"US","vinylColor":"Rojo (edición Armageddon)","specialEdition":"Armageddon Red Vinyl, remasterizado de cinta analógica"}'::jsonb),
  ('Portishead', 'Dummy', 80000, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop'], 1994, 'Disco debut de Portishead y pieza fundacional del trip hop, con la voz de Beth Gibbons sobre bases cinematográficas y samples de jazz. Ganador del Mercury Prize 1995, uno de los discos más influyentes de los años 90. Sellado de fábrica.', ARRAY['/records/portishead-dummy/1.jpg'], false, '2026-08-12', null, 1, true, '{"editionYear":2014,"label":"Go! Beat","discogsUrl":"https://www.discogs.com/release/6326631-Portishead-Dummy","country":"UK","barcode":"602537972050","isGatefold":true,"specialEdition":"180 gramos"}'::jsonb)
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
  edition_details = excluded.edition_details;

-- Costo de cada disco (ver record_costs / migration_009_profit_tracking.sql).
-- Matchea por artist+album, no necesita saber el id — anda tanto para los 6 discos
-- nuevos de arriba como para Can - Tago Mago, que ya existía.
insert into record_costs (record_id, cost)
select r.id, v.cost
from records r
join (values
  ('Miles Davis', 'Bitches Brew', 68320),
  ('Miles Davis', 'Kind Of Blue', 58560),
  ('Miles Davis', 'In A Silent Way', 59731),
  ('Jamiroquai', 'The Return Of The Space Cowboy', 86474),
  ('Funkadelic', 'Maggot Brain', 72224),
  ('Portishead', 'Dummy', 58560),
  ('Can', 'Tago Mago', 80344)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();
