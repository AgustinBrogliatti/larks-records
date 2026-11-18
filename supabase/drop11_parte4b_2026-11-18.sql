-- Larks Records -- Drop 11, parte 4b (fecha 23/11/2026): Bauhaus - Mask, The Gun Club - Fire of Love, Cocteau Twins - Four Calendar Cafe
-- (agotado), David Sylvian - Manafon (agotado) y DJ Shadow - Endtroducing..... (ya existia: se reemplaza por la edicion 30 aniversario).
-- Precio y stock segun el Excel; fichas segun Discogs. Se puede correr completo y repetir sin problema.

-- Cocteau Twins - Four Calendar Café
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Cocteau Twins', 'Four Calendar Café', 70000, 'Nuevo', null, 'Rock', ARRAY['Dream Pop', 'Alternative Rock', 'Ethereal'], 1993, 'Séptimo álbum de Cocteau Twins, de 1993, con "Evangeline", "Bluebeard", "Oil of Angels" y "Know Who You Are at Every Age". Reedición de 2024 de 4AD por el 30° aniversario, remasterizada por Robin Guthrie y con la primera edición prensada en Estados Unidos. Sellado de fábrica.', ARRAY['/records/cocteau-twins-four-calendar-cafe/1.jpg', '/records/cocteau-twins-four-calendar-cafe/2.jpg', '/records/cocteau-twins-four-calendar-cafe/3.jpg', '/records/cocteau-twins-four-calendar-cafe/4.jpg'], false, '2026-11-23', null, 0, false, false, '{"label":"4AD","country":"US","barcode":"191400061712","editionYear":2024,"discogsUrl":"https://www.discogs.com/release/29459938-Cocteau-Twins-Four-Calendar-Café","specialEdition":"Reedición, 30° aniversario, remasterizado por Robin Guthrie"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Bauhaus - Mask
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Bauhaus', 'Mask', 79000, 'Nuevo', null, 'Rock', ARRAY['Goth Rock', 'Post-Punk', 'New Wave'], 1981, 'Segundo álbum de Bauhaus, de 1981, con "Hair of the Dog", "Passion of Lovers", "Kick in the Eye" y "Mask". Reedición de 2013 de Beggars Banquet en LP con tapa doble (gatefold). Sellado de fábrica.', ARRAY['/records/bauhaus-mask/1.jpg', '/records/bauhaus-mask/2.jpg', '/records/bauhaus-mask/3.jpg'], false, '2026-11-23', null, 1, false, false, '{"label":"Beggars Banquet","country":"Europa","barcode":"607618206116","editionYear":2013,"discogsUrl":"https://www.discogs.com/release/36463827-Bauhaus-Mask","specialEdition":"Reedición","isGatefold":true}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- David Sylvian - Manafon
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Sylvian', 'Manafon', 90000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient', 'Experimental', 'Abstract'], 2009, 'Álbum de David Sylvian, de 2009, de canciones abstractas e improvisadas, con "The Rabbit Skinner", "Small Metal Gods", "The Greatest Living English Man" y "Manafon". Reedición de 2022 de Samadhisound / UMC en doble LP de 180 gramos, por primera vez en este formato, con tapa doble (gatefold) y fundas interiores impresas con créditos y lista de temas. Sellado de fábrica.', ARRAY['/records/david-sylvian-manafon/1.jpg', '/records/david-sylvian-manafon/2.jpg', '/records/david-sylvian-manafon/3.jpg', '/records/david-sylvian-manafon/4.jpg', '/records/david-sylvian-manafon/5.jpg'], false, '2026-11-23', 2, 0, false, false, '{"label":"Samadhisound / UMC","country":"Europa","barcode":"602438768769","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/24380228-David-Sylvian-Manafon","specialEdition":"Reedición, 180 gramos","isGatefold":true,"extras":["Fundas interiores impresas con créditos y lista de temas"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- DJ Shadow - Endtroducing.....
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('DJ Shadow', 'Endtroducing.....', 96000, 'Nuevo', null, 'Electrónica', ARRAY['Instrumental Hip Hop', 'Downtempo', 'Trip Hop'], 1996, 'Álbum debut de DJ Shadow, de 1996, considerado el primer disco construido casi enteramente a partir de samples y pieza fundacional del instrumental hip hop y el trip hop, con "Building Steam with a Grain of Salt", "Midnight in a Perfect World" y "What Does Your Soul Look Like". Edición de 2026 por el 30° aniversario, en doble LP remasterizado y masterizado a media velocidad en Abbey Road. Sellado de fábrica.', ARRAY['/records/dj-shadow-endtroducing/1.jpg', '/records/dj-shadow-endtroducing/2.jpg', '/records/dj-shadow-endtroducing/3.jpg', '/records/dj-shadow-endtroducing/4.jpg', '/records/dj-shadow-endtroducing/5.jpg'], false, '2026-11-23', 2, 1, false, false, '{"label":"[PIAS] / Mo Wax","country":"Europa","barcode":"5400863210021","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38426100-DJ-Shadow-Endtroducing","specialEdition":"30° aniversario, masterizado a media velocidad en Abbey Road"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Gun Club - Fire of Love
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Gun Club', 'Fire of Love', 67000, 'Nuevo', null, 'Rock', ARRAY['Punk', 'Psychobilly', 'Blues Rock'], 1981, 'Álbum debut de The Gun Club, de 1981, mezcla de punk, blues y rockabilly, con "Sex Beat", "She''s Like Heroin to Me", "Preaching the Blues" y "For the Love of Ivy". Reedición de 2025 de Blixa Sounds en LP, con funda interior a color. Sellado de fábrica.', ARRAY['/records/the-gun-club-fire-of-love/1.jpg', '/records/the-gun-club-fire-of-love/2.jpg', '/records/the-gun-club-fire-of-love/3.jpg', '/records/the-gun-club-fire-of-love/4.jpg', '/records/the-gun-club-fire-of-love/5.jpg'], false, '2026-11-23', null, 1, false, false, '{"label":"Blixa Sounds","country":"Mundial","barcode":"850947008979","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35944507-The-Gun-Club-Fire-Of-Love","specialEdition":"Reedición","extras":["Funda interior a color"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
