-- Larks Records — drop_4: llegó el stock físico de Bitches Brew, Kind Of Blue,
-- In A Silent Way, Tortoise TNT y Can Future Days (salen de "Próximo ingreso"/
-- "A pedido" y pasan a ser stock normal, con fotos reales y edición corregida
-- para Kind Of Blue e In A Silent Way, que no coincidían con la que llegó).
-- Sumo 3 discos nuevos (Brian Eno, Viejas Raíces, Jorge López Ruiz) y marco
-- Stereolab - Transient Noise como vendido (stock viejo). Correr en el SQL
-- Editor. Es upsert (matchea por artist+album): no duplica ni afecta a
-- ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Tortoise', 'TNT', 89000, 'Nuevo', null, 'Rock', ARRAY['Post Rock','Experimental'], 1998, 'Reedición doble de 2020 (Thrill Jockey). Sellado de fábrica.', ARRAY['/records/tortoise-tnt/1.jpg','/records/tortoise-tnt/2.jpg','/records/tortoise-tnt/3.jpg'], false, '2026-08-03', 2, 1, false, false, '{"editionYear":2016,"label":"Thrill Jockey","discogsUrl":"https://www.discogs.com/release/8024994-Tortoise-TNT","country":"US","barcode":"790377005011","isGatefold":true}'::jsonb),
  ('Can', 'Future Days', 76500, 'Nuevo', null, 'Rock', ARRAY['Krautrock','Ambient'], 1973, 'Reedición de Future Days. CAN es una de las bandas más influyentes del krautrock y la música experimental. Sellado de fábrica.', ARRAY['/records/can-future-days/1.jpg','/records/can-future-days/2.jpg','/records/can-future-days/3.jpg'], false, '2026-08-07', null, 2, false, false, '{"country":"US","editionYear":2021,"vinylColor":"Dorado","barcode":"724596938560","label":"Mute / Spoon Records","specialEdition":"Tapa embossed","discogsUrl":"https://www.discogs.com/release/18531604-Can-Future-Days"}'::jsonb),
  ('Stereolab', 'Transient Random-Noise Bursts With Announcements', 90000, 'Nuevo', null, 'Rock', ARRAY['Krautrock','Indie Rock','Experimental','Noise Rock'], 1993, 'Tercer álbum de Stereolab, entre el motorik y el pop experimental.', ARRAY['/records/stereolab-transient-random-noise/1.jpg','/records/stereolab-transient-random-noise/2.jpg'], false, '2026-08-05', 2, 0, false, false, '{"editionYear":2019,"label":"Duophonic Ultra High Frequency Disks / Warp Records","discogsUrl":"https://www.discogs.com/release/13581643-Stereolab-Transient-Random-Noise-Bursts-With-Announcements","country":"EU","barcode":"5060384615158"}'::jsonb),
  ('Miles Davis', 'Bitches Brew', 88000, 'Nuevo', null, 'Jazz', ARRAY['Fusion'], 1970, 'Obra maestra del jazz eléctrico, disco bisagra que abrió la puerta al jazz-fusion. Sellado de fábrica.', ARRAY['/records/miles-bitches-brew/1.jpg','/records/miles-bitches-brew/2.jpg','/records/miles-bitches-brew/3.jpg','/records/miles-bitches-brew/4.jpg'], false, '2026-08-12', 2, 1, false, false, '{"editionYear":2016,"label":"Columbia / Legacy / Sony Music","discogsUrl":"https://www.discogs.com/release/10676630-Miles-Davis-Bitches-Brew","country":"Europe","barcode":"888751119017","isGatefold":true,"specialEdition":"180 gramos"}'::jsonb),
  ('Miles Davis', 'Kind Of Blue', 80000, 'Nuevo', null, 'Jazz', ARRAY['Modal'], 1959, 'El disco de jazz más vendido de la historia, cumbre del jazz modal. Sellado de fábrica.', ARRAY['/records/miles-kind-of-blue/1.jpg'], false, '2026-08-12', null, 1, false, false, '{"editionYear":2015,"label":"Columbia / Legacy / Sony Music","discogsUrl":"https://www.discogs.com/release/21542230-Miles-Davis-Kind-Of-Blue","country":"Europe","barcode":"888751119215","specialEdition":"180 gramos"}'::jsonb),
  ('Miles Davis', 'In A Silent Way', 80000, 'Nuevo', null, 'Jazz', ARRAY['Post Bop','Fusion','Modal'], 1969, 'Disco bisagra entre el jazz acústico y el jazz-fusion eléctrico de Miles Davis. Sellado de fábrica.', ARRAY['/records/miles-silent/1.jpg','/records/miles-silent/2.jpg','/records/miles-silent/3.jpg'], false, '2026-08-12', null, 1, false, false, '{"editionYear":2015,"label":"Columbia / Legacy / Sony Music","discogsUrl":"https://www.discogs.com/release/24821150-Miles-Davis-In-A-Silent-Way","country":"Europe","barcode":"888751119413","specialEdition":"180 gramos"}'::jsonb),
  ('Brian Eno', 'Apollo: Atmospheres & Soundtracks', 96000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient'], 1983, 'Banda sonora ambient compuesta por Brian Eno junto a Daniel Lanois y Roger Eno, inspirada en las misiones espaciales del programa Apolo. Esta edición extendida de 2019 suma un segundo álbum inédito, "For All Mankind", compuesto especialmente para el documental homónimo. Sellado de fábrica.', ARRAY['/records/brian-eno-apollo/1.jpg','/records/brian-eno-apollo/2.jpg','/records/brian-eno-apollo/3.jpg','/records/brian-eno-apollo/4.jpg','/records/brian-eno-apollo/5.jpg','/records/brian-eno-apollo/6.jpg'], false, '2026-08-18', 2, 1, false, false, '{"editionYear":2019,"label":"UMC / Virgin EMI Records","discogsUrl":"https://www.discogs.com/release/13896514-Brian-Eno-With-Daniel-Lanois-Roger-Eno-Apollo-Atmospheres-Soundtracks-Extended-Edition","country":"Europe","barcode":"602577477720","isGatefold":true,"specialEdition":"Extended Edition — incluye el álbum bonus \"For All Mankind\", 180 gramos"}'::jsonb),
  ('Viejas Raíces', 'De Las Colonias Del Río De La Plata', 84000, 'Nuevo', null, 'Jazz', ARRAY['Latin Jazz','Fusion','Candombe'], 1976, 'Grupo de fusión liderado por Jorge López Ruiz y Pocho Lapouble, que combina candombe, folklore rioplatense y jazz eléctrico de los años 70. Reedición desde las cintas máster originales. Sellado de fábrica.', ARRAY['/records/viejas-raices-colonias/1.jpg','/records/viejas-raices-colonias/2.jpg','/records/viejas-raices-colonias/3.jpg','/records/viejas-raices-colonias/4.jpg','/records/viejas-raices-colonias/5.jpg','/records/viejas-raices-colonias/6.jpg'], false, '2026-08-18', null, 1, false, false, '{"editionYear":2021,"label":"Altercat Records","discogsUrl":"https://www.discogs.com/release/20140813-Viejas-Raíces-De-Las-Colonias-Del-Río-De-La-Plata","country":"Germany","barcode":"0048753258675","specialEdition":"Reedición desde cintas máster, con OBI"}'::jsonb),
  ('Jorge López Ruiz', 'Bronca Buenos Aires', 84000, 'Nuevo', null, 'Jazz', ARRAY['Avant-Garde','Free Jazz','Spoken Word'], 1971, 'Disco conceptual de jazz y poesía hablada, con la voz de José Tcherkaski recitando sobre arreglos de jazz de vanguardia inspirados en Buenos Aires. Pieza clave del jazz experimental argentino de los años 70. Sellado de fábrica.', ARRAY['/records/jorge-lopez-ruiz-bronca-buenos-aires/1.jpg','/records/jorge-lopez-ruiz-bronca-buenos-aires/2.jpg','/records/jorge-lopez-ruiz-bronca-buenos-aires/3.jpg','/records/jorge-lopez-ruiz-bronca-buenos-aires/4.jpg','/records/jorge-lopez-ruiz-bronca-buenos-aires/5.jpg'], false, '2026-08-18', null, 1, false, false, '{"editionYear":2022,"label":"Altercat Records","discogsUrl":"https://www.discogs.com/release/25205353-Jorge-López-Ruiz-Bronca-Buenos-Aires","country":"Germany","barcode":"0048753258828","specialEdition":"Reedición desde cintas máster"}'::jsonb)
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

-- Costo de los 3 discos nuevos (ver record_costs / migration_009_profit_tracking.sql).
insert into record_costs (record_id, cost)
select r.id, v.cost
from records r
join (values
  ('Viejas Raíces', 'De Las Colonias Del Río De La Plata', 68000),
  ('Jorge López Ruiz', 'Bronca Buenos Aires', 68000),
  ('Brian Eno', 'Apollo: Atmospheres & Soundtracks', 72000)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();

-- Notorious B.I.G. y Stereolab no cambian de precio/edición, solo tienen
-- fotos nuevas (mismos nombres de archivo /1.jpg, /2.jpg...) y Stereolab
-- pasa a stock 0 (vendido) — no hace falta correr nada para eso, ya está
-- reflejado arriba solo para Stereolab. Notorious no necesita UPDATE de SQL
-- porque las fotos son los mismos paths, ya se actualizaron solas en el repo.
