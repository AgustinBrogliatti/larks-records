-- Larks Records -- Drop 11, parte 4 (17/11/2026): Air - Moon Safari, King Crimson - Red, Alice In Chains (ya existian, llegaron:
-- se actualizan fotos, ficha, precio y stock y dejan de ser "a pedido"), mas Black Country New Road - For the First Time,
-- Brian Eno - Another Green World, The Prodigy - The Fat of the Land y Tricky - Maxinquaye (nuevos).
-- Precio y stock segun el Excel; fichas segun Discogs. Se puede correr completo y repetir sin problema.

-- Air - Moon Safari
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Air', 'Moon Safari', 72000, 'Nuevo', null, 'Electrónica', ARRAY['Downtempo', 'Synth-pop'], 1998, 'Álbum debut de Air, de 1998 e ícono del downtempo francés, con "La Femme d''Argent", "Sexy Boy", "All I Need" y "Kelly Watch the Stars". Reedición de 2023 de Parlophone en LP, prensada en Europa, con funda interior impresa con letras. Sellado de fábrica.', ARRAY['/records/air-moon-safari/1.jpg', '/records/air-moon-safari/2.jpg', '/records/air-moon-safari/3.jpg', '/records/air-moon-safari/4.jpg'], false, '2026-11-17', null, 1, false, false, '{"label":"Parlophone","country":"Europa","barcode":"724384497811","editionYear":2023,"discogsUrl":"https://www.discogs.com/release/31419368-AIR-Moon-Safari","specialEdition":"Reedición","extras":["Funda interior impresa con letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- King Crimson - Red
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('King Crimson', 'Red', 90000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock'], 1974, 'Séptimo álbum de King Crimson, de 1974 y último antes de su primera disolución, con "Red", "Fallen Angel" y "Starless". Reedición de 2013 de Discipline Global Mobile / Panegyric en LP de 200 gramos, con la mezcla estéreo original cortada de nuevo desde las cintas aprobadas por Robert Fripp. Sellado de fábrica.', ARRAY['/records/king-crimson-red/1.jpg', '/records/king-crimson-red/2.jpg', '/records/king-crimson-red/3.jpg', '/records/king-crimson-red/4.jpg'], false, '2026-11-17', null, 1, false, false, '{"label":"Discipline Global Mobile / Panegyric","country":"Europa","barcode":"633367910714","editionYear":2013,"discogsUrl":"https://www.discogs.com/release/4703409-King-Crimson-Red","specialEdition":"Reedición, 200 gramos","extras":["Postal con código de descarga MP3"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Alice In Chains - Alice In Chains
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Alice In Chains', 'Alice In Chains', 94000, 'Nuevo', null, 'Rock', ARRAY['Grunge', 'Alternative Metal', 'Hard Rock'], 1995, 'Álbum homónimo de Alice In Chains, de 1995, con "Grind", "Heaven Beside You", "Again" y "Over Now". Edición limitada de 2026 por el 30° aniversario, en doble LP de vinilo amarillo fluorescente, prensada en Estados Unidos. Sellado de fábrica.', ARRAY['/records/alice-in-chains-alice-in-chains/1.jpg', '/records/alice-in-chains-alice-in-chains/2.jpg', '/records/alice-in-chains-alice-in-chains/3.jpg', '/records/alice-in-chains-alice-in-chains/4.jpg'], false, '2026-11-17', 2, 1, false, false, '{"label":"Columbia / Legacy","country":"US","barcode":"198028486910","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/36375628-Alice-In-Chains-Alice-In-Chains","vinylColor":"Amarillo fluorescente","isGatefold":true,"specialEdition":"30° aniversario, edición limitada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Black Country, New Road - For the First Time
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Black Country, New Road', 'For the First Time', 80000, 'Nuevo', null, 'Rock', ARRAY['Post Rock', 'Experimental', 'Post-Punk'], 2021, 'Álbum debut de Black Country, New Road, de 2021, con "Athens, France", "Science Fair", "Sunglasses" y "Track X". Reedición de 2025 de Ninja Tune en LP de vinilo negro, prensada en Europa, con folleto de letras de 12" y código de descarga. Sellado de fábrica.', ARRAY['/records/black-country-new-road-for-the-first-time/1.jpg', '/records/black-country-new-road-for-the-first-time/2.jpg', '/records/black-country-new-road-for-the-first-time/3.jpg'], false, '2026-11-17', null, 1, false, false, '{"label":"Ninja Tune","country":"Europa","barcode":"5054429142396","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/34285987-Black-Country-New-Road-For-The-First-Time","specialEdition":"Reedición","extras":["Folleto de letras de 12\"","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Brian Eno - Another Green World
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Brian Eno', 'Another Green World', 76000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient', 'Art Rock', 'Experimental'], 1975, 'Tercer álbum solista de Brian Eno, de 1975, a medio camino entre la canción y el ambient, con "St. Elmo''s Fire", "In Dark Trees", "The Big Ship" y "Everything Merges with the Night". Reedición remasterizada de 2018 de Astralwerks en LP, prensada en Estados Unidos. Sellado de fábrica.', ARRAY['/records/brian-eno-another-green-world/1.jpg', '/records/brian-eno-another-green-world/2.jpg', '/records/brian-eno-another-green-world/3.jpg', '/records/brian-eno-another-green-world/4.jpg'], false, '2026-11-17', null, 1, false, false, '{"label":"Astralwerks","country":"US","barcode":"602557951639","editionYear":2018,"discogsUrl":"https://www.discogs.com/release/11466726-Eno-Another-Green-World","specialEdition":"Reedición, remasterizado"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Prodigy - The Fat of the Land
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Prodigy', 'The Fat of the Land', 98000, 'Nuevo', null, 'Electrónica', ARRAY['Big Beat', 'Breakbeat', 'Electro'], 1997, 'Tercer álbum de The Prodigy, de 1997, con "Smack My Bitch Up", "Breathe", "Firestarter" y "Diesel Power". Reedición de 2020 de XL Recordings en doble LP, con tapa simple y una funda interior ilustrada para cada disco. Sellado de fábrica.', ARRAY['/records/the-prodigy-the-fat-of-the-land/1.jpg', '/records/the-prodigy-the-fat-of-the-land/2.jpg', '/records/the-prodigy-the-fat-of-the-land/3.jpg'], false, '2026-11-17', 2, 1, false, false, '{"label":"XL Recordings","country":"UK","barcode":"634904012113","editionYear":2020,"discogsUrl":"https://www.discogs.com/release/17467951-Prodigy-The-Fat-Of-The-Land","specialEdition":"Reedición","extras":["Una funda interior ilustrada para cada disco"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Tricky - Maxinquaye
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Tricky', 'Maxinquaye', 84000, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop', 'Downtempo', 'Leftfield'], 1995, 'Álbum debut de Tricky, de 1995 y uno de los discos fundacionales del trip hop, con "Overcome", "Ponderosa", "Black Steel" y "Hell Is Round the Corner". Reedición de 2018 de Island / UMe en LP de 180 gramos. Sellado de fábrica.', ARRAY['/records/tricky-maxinquaye/1.jpg', '/records/tricky-maxinquaye/2.jpg', '/records/tricky-maxinquaye/3.jpg'], false, '2026-11-17', null, 1, false, false, '{"label":"Island Records / UMe","country":"US","barcode":"602567752141","editionYear":2018,"discogsUrl":"https://www.discogs.com/release/12612935-Tricky-Maxinquaye","specialEdition":"Reedición, 180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
