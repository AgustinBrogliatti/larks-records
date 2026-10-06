-- Larks Records -- sumo 3 discos al catalogo como 'a pedido' (drop 9 octubre): Echo & The Bunnymen - Porcupine, Nine Inch Nails - The Fragile, New Order - Substance.
-- Ademas actualiza el precio de Pixies - Surfer Rosa a 74000.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Echo & The Bunnymen', 'Porcupine', 78000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'New Wave', 'Alternative Rock'], 1983, 'Tercer álbum de Echo & The Bunnymen, con "The Cutter" y "Back of Love". Un clásico del post-punk y la new wave británica, grabado entre cuerdas y percusión sobre la tapa de un glaciar islandés. Reedición remasterizada en vinilo de 180 gramos.', ARRAY['/records/echo-and-the-bunnymen-porcupine/1.jpg'], false, '2026-10-05', null, 1, true, false, '{"editionYear": 2021, "label": "Korova (Rhino / Warner)", "discogsUrl": "https://www.discogs.com/release/20600713-Echo-The-Bunnymen-Porcupine", "country": "Europa", "barcode": "190295360870", "specialEdition": "Remasterizado, 180 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nine Inch Nails', 'The Fragile', 96000, 'Nuevo', null, 'Rock', ARRAY['Industrial Metal', 'Alternative Rock', 'Art Rock'], 1999, 'Doble álbum de Nine Inch Nails de 1999, con "We''re in This Together" y "The Day the World Went Away". Edición definitiva en triple LP de 180 gramos, remasterizada en 2016 por Trent Reznor y el director de arte John Crawford.', ARRAY['/records/nine-inch-nails-the-fragile/1.jpg'], false, '2026-10-05', 3, 1, true, false, '{"editionYear": 2017, "label": "Nothing Records / Interscope Records", "discogsUrl": "https://www.discogs.com/release/10694620-Nine-Inch-Nails-The-Fragile", "country": "US", "barcode": "602557142778", "specialEdition": "Definitive Edition, 180 gramos, remasterizado en 2016 por Trent Reznor", "extras": ["Tarjeta de descarga en alta resolución"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('New Order', 'Substance', 90000, 'Nuevo', null, 'Electrónica', ARRAY['Synth-pop', 'New Wave'], 1987, 'Recopilación de singles de New Order de 1987, con "Blue Monday", "Bizarre Love Triangle" y "True Faith". Reedición remasterizada en doble LP de 180 gramos, con tapa en relieve y fundas internas impresas.', ARRAY['/records/new-order-substance/1.jpg'], false, '2026-10-05', 2, 1, true, false, '{"editionYear": 2023, "label": "Factory (Warner Music UK)", "discogsUrl": "https://www.discogs.com/release/28855534-New-Order-Substance", "country": "Mundial", "barcode": "190295928889", "specialEdition": "Remasterizado, 180 gramos, tapa en relieve y fundas internas impresas"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

update records set price = 74000 where artist = 'Pixies' and album = 'Surfer Rosa';
