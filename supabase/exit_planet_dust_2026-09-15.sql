-- Larks Records — sumo The Chemical Brothers - Exit Planet Dust al catálogo
-- como "a pedido" (ya lo compraste, pero lo mostramos como a pedido a
-- propósito). Correr en el SQL Editor. Es upsert (matchea por
-- artist+album): no duplica ni afecta a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('The Chemical Brothers', 'Exit Planet Dust', 88000, 'Nuevo', null, 'Electrónica', ARRAY['Breakbeat','Trip Hop','Big Beat'], 1995, 'Álbum debut de The Chemical Brothers, el disco que definió el sonido big beat con la fusión de breaks, hip hop y música de baile de los 90.', ARRAY['/records/chemical-brothers-exit-planet-dust/1.jpg'], false, '2026-09-15', 2, 1, true, false, '{"editionYear":2017,"label":"Astralwerks / Capitol Music Group","discogsUrl":"https://www.discogs.com/release/9658363-The-Chemical-Brothers-Exit-Planet-Dust","country":"US","barcode":"602557275292","specialEdition":"Reempaquetado con el arte original de la primera prensa, cortado desde los lacquers originales por Mike Marsh, aprobado por Ed Simons y Tom Rowlands"}'::jsonb)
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
