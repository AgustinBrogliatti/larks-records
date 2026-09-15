-- Larks Records — cargo Slint - Spiderland desde cero. Ejemplar usado, ya
-- vendido ($60.000) — se carga en stock 0 para tener el registro completo
-- del catálogo (mismo criterio que Ronroco y He's Coming). Correr en el
-- SQL Editor. Es upsert (matchea por artist+album): no duplica ni afecta a
-- ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Slint', 'Spiderland', 60000, 'Usado', null, 'Rock', ARRAY['Alternative Rock','Math Rock','Post Rock'], 1991, 'Segundo y último álbum de Slint, grabado en Louisville en 1990 y publicado cuando la banda ya se había separado. Pieza fundacional del post-rock y el math rock, con una crudeza que marcó a toda una generación de bandas posteriores.', ARRAY['/records/slint-spiderland/1.jpg','/records/slint-spiderland/2.jpg','/records/slint-spiderland/3.jpg'], false, '2026-09-08', null, 0, false, false, '{"editionYear":2023,"label":"Touch And Go","discogsUrl":"https://www.discogs.com/release/30638725-Slint-Spiderland","country":"USA & Europe","barcode":"036172076413","specialEdition":"180 gramos, vinilo PET (material 100% reciclable, libre de PVC y ftalatos), fabricado por Green Vinyl Records"}'::jsonb)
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
