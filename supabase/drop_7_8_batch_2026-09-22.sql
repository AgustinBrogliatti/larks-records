-- Larks Records -- sumo 7 discos nuevos al catalogo (drop_7/drop_8, usados fix)
-- Nico Desertshore, Marilyn Manson Chapter 2, RHCP By The Way (usado),
-- Sonic Youth Dirty (usado), Daft Punk Homework Nacional (usado),
-- Gustavo Cerati +Bien (usado), Tool Undertow (usado)

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nico', 'Desertshore', 73000, 'Nuevo', null, 'Rock', ARRAY['Folk Rock', 'Experimental', 'Avant-Garde'], 1970, 'Tercer álbum de Nico, producido por John Cale, un disco austero y espectral construido en torno a su armonio y su voz grave. Uno de los pilares del art rock experimental de los 70.', ARRAY['/records/nico-desertshore/1.jpg', '/records/nico-desertshore/2.jpg', '/records/nico-desertshore/3.jpg'], false, '2026-09-22', null, 1, false, false, '{"editionYear": 2024, "label": "Domino", "discogsUrl": "https://www.discogs.com/release/30222212-Nico-Desertshore", "country": "Worldwide"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Marilyn Manson', 'One Assassination Under God (Chapter 2)', 80000, 'Nuevo', null, 'Rock', ARRAY['Goth Rock', 'Alternative Rock', 'Industrial Metal'], 2026, 'Segunda parte del díptico conceptual de Marilyn Manson, que continúa la crudeza industrial y teatral de "Chapter 1" con una producción más oscura y directa.', ARRAY['/records/marilyn-manson-chapter-2/1.jpg', '/records/marilyn-manson-chapter-2/2.jpg'], false, '2026-09-22', null, 1, false, false, '{"editionYear": 2026, "label": "Nuclear Blast Records", "discogsUrl": "https://www.discogs.com/release/38132055-Marilyn-Manson-One-Assassination-Under-God-Chapter-2", "country": "Worldwide", "vinylColor": "Green And Blue Marble", "barcode": "4065629763275"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Red Hot Chili Peppers', 'By The Way', 55000, 'Usado', null, 'Rock', ARRAY['Alternative Rock', 'Funk Rock'], 2002, 'Séptimo álbum de Red Hot Chili Peppers, con un costado más melódico y luminoso que sus discos anteriores, apoyado en las armonías vocales de John Frusciante.', ARRAY['/records/red-hot-chili-peppers-by-the-way/1.jpg', '/records/red-hot-chili-peppers-by-the-way/2.jpg', '/records/red-hot-chili-peppers-by-the-way/3.jpg', '/records/red-hot-chili-peppers-by-the-way/4.jpg', '/records/red-hot-chili-peppers-by-the-way/5.jpg'], false, '2026-09-22', 2, 1, false, false, '{"editionYear": 2023, "label": "Warner Records", "discogsUrl": "https://www.discogs.com/release/27915669-Red-Hot-Chili-Peppers-By-The-Way", "country": "Argentina", "barcode": "093624814016", "specialEdition": "Serie Vinilos De Colección"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'Dirty', 65000, 'Usado', null, 'Rock', ARRAY['Alternative Rock', 'Noise Rock', 'Indie Rock'], 1992, 'Sexto álbum de Sonic Youth, el más directo y cercano al rock alternativo mainstream de su catálogo, producido junto a Butch Vig.', ARRAY['/records/sonic-youth-dirty/1.jpg', '/records/sonic-youth-dirty/2.jpg', '/records/sonic-youth-dirty/3.jpg', '/records/sonic-youth-dirty/4.jpg'], false, '2026-09-22', 2, 1, false, false, '{"editionYear": 2016, "label": "DGC / UMe", "discogsUrl": "https://www.discogs.com/release/8667735-Sonic-Youth-Dirty", "country": "US", "barcode": "602547349354"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Daft Punk', 'Homework (Nacional)', 52000, 'Usado', null, 'Electrónica', ARRAY['French House'], 1997, 'Álbum debut de Daft Punk, pilar del French House. Edición nacional argentina en vinilo rojo con funda gatefold.', ARRAY['/records/daft-punk-homework-nacional/1.jpg', '/records/daft-punk-homework-nacional/2.jpg', '/records/daft-punk-homework-nacional/3.jpg', '/records/daft-punk-homework-nacional/4.jpg', '/records/daft-punk-homework-nacional/5.jpg'], false, '2026-09-22', 2, 1, false, false, '{"editionYear": 2022, "label": "Parlophone / Plaza Independencia Música", "discogsUrl": "https://www.discogs.com/release/30557413-Daft-Punk-Homework", "country": "Argentina", "barcode": "724384260910", "vinylColor": "Rojo", "isGatefold": true, "specialEdition": "Edición nacional"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gustavo Cerati', '+Bien (Música De La Película Por Gustavo Cerati)', 30000, 'Usado', null, 'Electrónica', ARRAY['New Age', 'Downtempo', 'Ambient'], 2001, 'Banda sonora compuesta por Gustavo Cerati para la película "+Bien", un trabajo instrumental y atmosférico alejado del formato canción, entre el downtempo y el ambient.', ARRAY['/records/gustavo-cerati-mas-bien/1.jpg', '/records/gustavo-cerati-mas-bien/2.jpg', '/records/gustavo-cerati-mas-bien/3.jpg', '/records/gustavo-cerati-mas-bien/4.jpg'], false, '2026-09-22', null, 1, false, false, '{"discogsUrl": "https://www.discogs.com/master/410491-Gustavo-Cerati--Bien-Musica-De-La-Pelicula-Por-Gustavo-Cerati"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Tool', 'Undertow (Usado)', 64000, 'Usado', null, 'Rock', ARRAY['Alternative Metal', 'Progressive Metal'], 1993, 'Álbum debut de Tool, producido junto a Sylvia Massy: un disco denso y oscuro que sentó las bases del metal progresivo de la banda, con "Sober" y "Prison Sex" como puntas de lanza.', ARRAY['/records/tool-undertow-usado/1.jpg', '/records/tool-undertow-usado/2.jpg', '/records/tool-undertow-usado/3.jpg', '/records/tool-undertow-usado/4.jpg'], false, '2026-09-22', 2, 1, false, false, '{"editionYear": 2006, "label": "Volcano / Tool Dissectional", "discogsUrl": "https://www.discogs.com/release/1157598-Tool-Undertow", "country": "US", "barcode": "614223105215"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, condition_grade = excluded.condition_grade, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
