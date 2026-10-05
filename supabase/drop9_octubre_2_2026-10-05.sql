-- Larks Records -- sumo 6 discos al catalogo como 'a pedido' (drop 9 octubre, carrito Amazon del 2026-10-05)
-- American Football (self-titled), Gang of Four - Entertainment!, Sonic Youth - Washing Machine, Gorillaz - The Mountain, Pixies - Surfer Rosa, Alice In Chains (30th Anniversary)

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('American Football', 'American Football', 76000, 'Nuevo', null, 'Rock', ARRAY['Emo', 'Midwest Emo', 'Math Rock'], 1999, 'Debut homónimo de American Football, el disco que definió el sonido del midwest emo con guitarras entrelazadas, trompeta y la casa de la tapa como imagen de toda una escena. Edición en vinilo azul humo.', ARRAY['/records/american-football-self-titled/1.jpg'], false, '2026-10-05', null, 1, true, false, '{"editionYear": 2005, "label": "Polyvinyl Records", "vinylColor": "Azul humo", "barcode": "644110002518"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gang of Four', 'Entertainment!', 92000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'Art Punk', 'Funk Rock'], 1979, 'Debut de Gang of Four, uno de los discos fundacionales del post-punk, con guitarras filosas, bajo funk y letras políticas. Reedición 2022 remasterizada desde las cintas originales.', ARRAY['/records/gang-of-four-entertainment/1.jpg'], false, '2026-10-05', null, 1, true, false, '{"editionYear": 2022, "label": "Matador", "barcode": "191401174213", "specialEdition": "Remasterizado desde las cintas originales por Frank Arkwright en Abbey Road, con supervisión de Jon King"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'Washing Machine', 64500, 'Nuevo', null, 'Rock', ARRAY['Noise Rock', 'Alternative Rock', 'Experimental'], 1995, 'Disco de 1995 de Sonic Youth, con "Little Trouble Girl" y la épica "The Diamond Sea" de casi veinte minutos. Reedición remasterizada en doble LP.', ARRAY['/records/sonic-youth-washing-machine/1.jpg'], false, '2026-10-05', 2, 1, true, false, '{"editionYear": 2016, "label": "Geffen / Universal Music Group", "barcode": "602547431073", "specialEdition": "Reedición remasterizada, incluye código de descarga"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gorillaz', 'The Mountain', 92000, 'Nuevo', null, 'Electrónica', ARRAY['Art Pop', 'Alternative Rock', 'Trip Hop'], 2026, 'Último álbum de Gorillaz, de 2026, con arte original de Jamie Hewlett. Doble LP en bio vinilo negro, tapa gatefold con cubierta lenticular, fundas internas impresas e inserto de 12".', ARRAY['/records/gorillaz-the-mountain/1.jpg'], false, '2026-10-05', 2, 1, true, false, '{"editionYear": 2026, "label": "Kong Studios Essex Limited / The Orchard", "vinylColor": "Negro (bio vinilo)", "isGatefold": true, "barcode": "199538688146", "specialEdition": "Tapa lenticular, fundas internas impresas e inserto de 12\""}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pixies', 'Surfer Rosa', 72000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Indie Rock', 'Noise Pop'], 1988, 'Debut en formato largo de Pixies, grabado por Steve Albini, con "Gigantic" y "Where Is My Mind?". Edición deluxe en vinilo de 180 gramos.', ARRAY['/records/pixies-surfer-rosa/1.jpg'], false, '2026-10-05', null, 1, true, false, '{"editionYear": 2004, "label": "4AD", "barcode": "652637080315", "specialEdition": "180 gramos, deluxe"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Alice In Chains', 'Alice In Chains', 96500, 'Nuevo', null, 'Rock', ARRAY['Grunge', 'Alternative Metal', 'Hard Rock'], 1995, 'Álbum homónimo de Alice In Chains de 1995, con "Grind" y "Heaven Beside You". Edición 30° aniversario en doble LP de vinilo color.', ARRAY['/records/alice-in-chains-alice-in-chains/1.jpg', '/records/alice-in-chains-alice-in-chains/2.jpg'], false, '2026-10-05', 2, 1, true, false, '{"editionYear": 2026, "label": "Legacy Recordings / Columbia", "vinylColor": "Amarillo", "barcode": "198028486910", "specialEdition": "30° aniversario"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
