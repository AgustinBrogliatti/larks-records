-- Larks Records — drop_5: sumo Gustavo Santaolalla - Ronroco y Roy Ayers
-- Ubiquity - He's Coming al catálogo. Son discos que ya se vendieron
-- (a Juan Zarate y a Leila respectivamente, ver planilla de ventas), pero
-- quedan cargados en stock 0 para tener el registro completo del catálogo.
-- Correr en el SQL Editor. Es upsert (matchea por artist+album): no duplica
-- ni afecta a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Gustavo Santaolalla', 'Ronroco', 84000, 'Nuevo', null, 'Folk', ARRAY['Acoustic','World'], 1998, 'Disco instrumental de Gustavo Santaolalla, con el charango y el ronroco como protagonistas de un paisaje sonoro andino y cinematográfico, mundialmente conocido por su uso en bandas sonoras como Babel y Diarios de Motocicleta.', ARRAY['/records/gustavo-santaolalla-ronroco/1.jpg','/records/gustavo-santaolalla-ronroco/2.jpg','/records/gustavo-santaolalla-ronroco/3.jpg','/records/gustavo-santaolalla-ronroco/4.jpg'], false, '2026-08-26', null, 0, false, false, '{"editionYear":2024,"label":"Nonesuch","discogsUrl":"https://www.discogs.com/release/29604676-Gustavo-Santaolalla-Ronroco","country":"Worldwide","barcode":"075597901627"}'::jsonb),
  ('Roy Ayers Ubiquity', 'He''s Coming', 74800, 'Nuevo', null, 'Funk', ARRAY['Soul-Jazz','Jazz-Funk'], 1972, 'Uno de los discos más buscados del soul-jazz setentero, con Roy Ayers Ubiquity fusionando funk, jazz y soul en clave espiritual. Esta es la reedición de la serie Verve Vault, 180 gramos.', ARRAY['/records/roy-ayers-hes-coming/1.jpg','/records/roy-ayers-hes-coming/2.jpg','/records/roy-ayers-hes-coming/3.jpg'], false, '2026-08-26', null, 0, false, false, '{"editionYear":2026,"label":"Polydor / Verve Records","discogsUrl":"https://www.discogs.com/release/37828986-Roy-Ayers-Ubiquity-Hes-Coming","country":"Germany","barcode":"199957337441","specialEdition":"Verve Vault Series, 180 gramos"}'::jsonb)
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
  ('Gustavo Santaolalla', 'Ronroco', 70000),
  ('Roy Ayers Ubiquity', 'He''s Coming', 53900)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();
