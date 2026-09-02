-- Larks Records — drop_7: sumo al catálogo los "próximos ingresos" Joy
-- Division - Unknown Pleasures, Cocteau Twins - Heaven Or Las Vegas, Aphex
-- Twin - Richard D. James Album, Coldplay - Parachutes y Pulp - More.
-- (todos ya asegurados, llegan en estos días, se reservan por WhatsApp).
-- También sumo De La Soul - 3 Feet High and Rising como "a pedido" (todavía
-- no se consiguió, hay que encargarlo). Ojo: "Pulp - More." es el álbum de
-- regreso de 2025, un disco distinto de "Pulp - Different Class" que ya
-- está en el catálogo (no lo toca). Correr en el SQL Editor. Es upsert
-- (matchea por artist+album): no duplica ni afecta a ningún otro disco de
-- la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('De La Soul', '3 Feet High and Rising', 96000, 'Nuevo', null, 'Hip Hop', ARRAY['Conscious'], 1989, 'Disco debut de De La Soul, pilar fundacional del hip hop consciente y del sampleo psicodélico de fines de los 80. Reedición en vinilo amarillo opaco, 180 gramos, con insert tipo cómic.', ARRAY['/records/de-la-soul-3-feet-high-and-rising/1.jpg'], false, '2026-09-01', 2, 1, true, false, '{"editionYear":2023,"label":"AOI Records / Chrysalis","discogsUrl":"https://www.discogs.com/release/26293016","country":"US","barcode":"810098502580","specialEdition":"180 gramos, vinilo amarillo opaco (Yellow Opaque), incluye insert tipo cómic"}'::jsonb),
  ('Joy Division', 'Unknown Pleasures', 70000, 'Nuevo', null, 'Rock', ARRAY['New Wave','Post-Punk'], 1979, 'Álbum debut de Joy Division, uno de los discos fundacionales del post-punk, con la producción atmosférica de Martin Hannett y la icónica tapa diseñada por Peter Saville. Reedición de 180 gramos con funda texturada, remasterizada desde las cintas de 2007.', ARRAY['/records/joy-division-unknown-pleasures/1.jpg'], false, '2026-09-01', null, 1, false, true, '{"editionYear":2015,"label":"Factory / Warner Records 90","discogsUrl":"https://www.discogs.com/release/7132498","country":"Europa","barcode":"0825646183906","specialEdition":"180 gramos, funda texturada, remasterizado desde las cintas de 2007"}'::jsonb),
  ('Cocteau Twins', 'Heaven Or Las Vegas', 78000, 'Nuevo', null, 'Rock', ARRAY['Dream Pop','Ethereal'], 1990, 'Sexto álbum de Cocteau Twins, cumbre del dream pop y la voz etérea de Elizabeth Fraser sobre texturas de guitarra y sintetizador. Reedición de 180 gramos remasterizada desde cintas HD Audio.', ARRAY['/records/cocteau-twins-heaven-or-las-vegas/1.jpg'], false, '2026-09-01', null, 1, false, true, '{"editionYear":2014,"label":"4AD","discogsUrl":"https://www.discogs.com/release/5876465","country":"UK, Europa y US","barcode":"652637342017","specialEdition":"180 gramos, remasterizado desde HD Audio"}'::jsonb),
  ('Aphex Twin', 'Richard D. James Album', 89000, 'Nuevo', null, 'Electrónica', ARRAY['IDM','Acid','Abstract','Jungle','Drum n Bass','Experimental'], 1996, 'Tercer álbum de Richard D. James bajo el nombre Aphex Twin, que combina melodías delicadas con breakbeats distorsionados y programación extrema. Reedición oficial de Warp Records en 180 gramos.', ARRAY['/records/aphex-twin-richard-d-james-album/1.jpg'], false, '2026-09-01', null, 1, false, true, '{"editionYear":2012,"label":"Warp Records","discogsUrl":"https://www.discogs.com/release/3979643","country":"UK","barcode":"801061004316","specialEdition":"180 gramos, reedición oficial de Warp"}'::jsonb),
  ('Coldplay', 'Parachutes', 79000, 'Nuevo', null, 'Rock', ARRAY['Pop Rock'], 2000, 'Álbum debut de Coldplay, con "Yellow" como su tema más emblemático, que los catapultó a la escena del rock británico de comienzos de los 2000. Edición conmemorativa en vinilo transparente inyectado, fabricado con botellas de agua recicladas.', ARRAY['/records/coldplay-parachutes/1.jpg'], false, '2026-09-01', null, 1, false, true, '{"editionYear":2025,"label":"Parlophone","discogsUrl":"https://www.discogs.com/release/34818842","country":"Worldwide","barcode":"5021732630865","vinylColor":"Transparente","specialEdition":"Vinilo inyectado fabricado con botellas de agua recicladas (EcoRecord), 140 gramos"}'::jsonb),
  ('Pulp', 'More.', 84000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock','Alternative Rock'], 2025, 'Álbum de regreso de Pulp después de 24 años, que retoma su mirada irónica y observacional sobre la vida cotidiana. Primera edición en vinilo negro estándar.', ARRAY['/records/pulp-more/1.jpg'], false, '2026-09-01', null, 1, false, true, '{"editionYear":2025,"label":"Rough Trade","discogsUrl":"https://www.discogs.com/release/34172569","country":"Europa","barcode":"191402054118"}'::jsonb)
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

-- Costo de cada disco (ver record_costs / migration_009_profit_tracking.sql).
insert into record_costs (record_id, cost)
select r.id, v.cost
from records r
join (values
  ('De La Soul', '3 Feet High and Rising', 76276),
  ('Joy Division', 'Unknown Pleasures', 46450),
  ('Cocteau Twins', 'Heaven Or Las Vegas', 51568),
  ('Aphex Twin', 'Richard D. James Album', 68453),
  ('Coldplay', 'Parachutes', 58674),
  ('Pulp', 'More.', 64541)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();
