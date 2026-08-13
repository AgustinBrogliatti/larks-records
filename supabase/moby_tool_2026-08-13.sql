-- Larks Records — sumo Moby - Play (ed. limitada 2016) y Tool - Undertow (reedición 2006).
-- Correr en el SQL Editor. Es upsert (matchea por artist+album): no duplica ni afecta
-- a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, edition_details)
values
  ('Moby', 'Play', 110000, 'Nuevo', null, 'Electrónica', ARRAY['Breakbeat','Leftfield','Downtempo','Trip Hop'], 1999, 'El disco que catapultó a Moby al mainstream, mezclando samples de blues y gospel de campo (Alan Lomax) con producción electrónica e himnos como "Porcelain", "Natural Blues" y "Honey". Esta es la edición limitada de 2016, prensada por Optimal Media en Alemania — la reedición en vinilo más buscada de Play por su calidad de corte y prensado. Sellado de fábrica.', ARRAY['/records/moby-play/1.jpg'], false, '2026-08-13', 2, 1, false, '{"editionYear":2016,"label":"Mute / BMG","discogsUrl":"https://www.discogs.com/release/8465720-Moby-Play","country":"Europe","barcode":"5016025311729","specialEdition":"180 gramos — Edición limitada, prensada por Optimal Media GmbH"}'::jsonb),
  ('Tool', 'Undertow', 78000, 'Nuevo', null, 'Rock', ARRAY['Hard Rock','Prog Rock'], 1993, 'Álbum debut de Tool, producido junto a Sylvia Massy: un disco denso y oscuro que sentó las bases del metal progresivo de la banda, con "Sober" y "Prison Sex" como puntas de lanza. Reedición en vinilo doble de 2006 (Volcano / Tool Dissectional). Sellado de fábrica.', ARRAY['/records/tool-undertow/1.jpg'], false, '2026-08-13', 2, 1, false, '{"editionYear":2006,"label":"Volcano / Tool Dissectional","discogsUrl":"https://www.discogs.com/release/1157598-Tool-Undertow","country":"US","barcode":"614223105215"}'::jsonb)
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

-- Costo de cada disco: todavía no lo pasaste, cargalo cuando quieras en
-- Table Editor > record_costs (record_id + cost) — ver punto 7 del README.
