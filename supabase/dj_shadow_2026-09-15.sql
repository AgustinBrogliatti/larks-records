-- Larks Records — sumo DJ Shadow - Endtroducing..... al catálogo como
-- "a pedido". No lleva record_costs porque todavía no se compró. Correr
-- en el SQL Editor. Es upsert (matchea por artist+album): no duplica ni
-- afecta a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('DJ Shadow', 'Endtroducing.....', 94000, 'Nuevo', null, 'Electrónica', ARRAY['Instrumental Hip Hop','Downtempo','Trip Hop'], 1996, 'Álbum debut de DJ Shadow, considerado el primer disco construido casi enteramente a partir de samples. Pieza fundacional del instrumental hip hop y el trip hop. Edición 25 aniversario masterizada a media velocidad en Abbey Road.', ARRAY['/records/dj-shadow-endtroducing/1.jpg'], false, '2026-09-15', 2, 1, true, false, '{"editionYear":2024,"label":"Mo Wax / Island Records / [PIAS]","discogsUrl":"https://www.discogs.com/release/30298511-DJ-Shadow-Endtroducing","country":"Europa","barcode":"5400863157159","isGatefold":true,"specialEdition":"25th Anniversary Edition, masterizado a media velocidad en Abbey Road"}'::jsonb)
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
