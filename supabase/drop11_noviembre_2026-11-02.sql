-- Larks Records -- drop 11 de noviembre (2/11/2026): fotos nuevas, fichas segun Discogs; precio y stock segun el Excel.
--   * Discos nuevos: Station to Station, California, Frog In Boiling Water, Discovery, Moving Pictures,
--     Slow Riot for New Zero Kanada, G_d's Pee AT STATE'S END!, Album - Generic Flipper.
--   * Ya existentes: Wire - Chairs Missing y Polygon Window pasan de "a pedido" a stock con fotos propias;
--     Massive Attack - Blue Lines es solo actualizacion de fotos.
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/wire-chairs-missing/1.jpg', '/records/wire-chairs-missing/2.jpg', '/records/wire-chairs-missing/3.jpg'], created_at = '2026-11-02', price = 78500, stock = 3, pre_order = false, description = 'Segundo álbum de Wire, de 1978, puente entre el post-punk más filoso y el art rock experimental. Reedición de 2018 de Pinkflag, con funda interior impresa con letras. Sellado de fábrica.', edition_details = '{"editionYear":2018,"label":"Pinkflag","barcode":"5024545812411","discogsUrl":"https://www.discogs.com/release/31405538-Wire-Chairs-Missing","country":"Europa","extras":["Funda interior impresa con letras"]}' where artist = 'Wire' and album = 'Chairs Missing';
update records set images = ARRAY['/records/polygon-window-surfing-sine-waves/1.jpg', '/records/polygon-window-surfing-sine-waves/2.jpg', '/records/polygon-window-surfing-sine-waves/3.jpg', '/records/polygon-window-surfing-sine-waves/4.jpg'], created_at = '2026-11-02', price = 110000, stock = 1, pre_order = false, description = 'Alias de Aphex Twin para Warp Records, pieza clave del IDM de principios de los 90. Edición expandida de 2025 en triple LP con funda gatefold, que reúne el álbum original de 1993, el EP "Quoth" y la reedición de 2001. Sellado de fábrica.', edition_details = '{"editionYear":2025,"label":"Warp Records","barcode":"5056818803017","discogsUrl":"https://www.discogs.com/release/35151985-Polygon-Window-Surfing-On-Sine-Waves","country":"Mundial","isGatefold":true,"specialEdition":"Expanded Edition, edición limitada"}' where artist = 'Polygon Window (Aphex Twin)' and album = 'Surfing On Sine Waves';
update records set images = ARRAY['/records/massive-attack-blue-lines/1.jpg', '/records/massive-attack-blue-lines/2.jpg', '/records/massive-attack-blue-lines/3.jpg'], created_at = '2026-11-02' where artist = 'Massive Attack' and album = 'Blue Lines';

-- David Bowie - Station to Station
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Bowie', 'Station to Station', 84000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Funk'], 1976, 'Décimo álbum de David Bowie, de 1976, con "Golden Years", "TVC 15" y "Wild Is the Wind". Edición del 50 aniversario (2026) de Parlophone, remasterizada en half-speed desde las cintas originales y prensada en Alemania. Sellado de fábrica.', ARRAY['/records/david-bowie-station-to-station/1.jpg', '/records/david-bowie-station-to-station/2.jpg', '/records/david-bowie-station-to-station/3.jpg', '/records/david-bowie-station-to-station/4.jpg', '/records/david-bowie-station-to-station/5.jpg'], false, '2026-11-02', null, 1, false, false, '{"label":"Parlophone","country":"Alemania","barcode":"5021732811189","discogsUrl":"https://www.discogs.com/release/36270532-David-Bowie-Station-To-Station","editionYear":2026,"specialEdition":"50 aniversario, remasterizado en half-speed, prensado en Alemania"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Mr. Bungle - California
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Mr. Bungle', 'California', 90000, 'Nuevo', null, 'Rock', ARRAY['Experimental Rock', 'Alternative Metal'], 1999, 'Tercer álbum de Mr. Bungle, de 1999, un collage de surf, doo-wop, lounge y metal con "Retrovertigo" y "Pink Cigarette". Edición Rocktober 2025 de Rhino / Warner Records: doble LP remasterizado en vinilo Ruby Translucent con el bonus track "Gnosterces", prensado en EE.UU. Sellado de fábrica.', ARRAY['/records/mr-bungle-california/1.jpg', '/records/mr-bungle-california/2.jpg', '/records/mr-bungle-california/3.jpg', '/records/mr-bungle-california/4.jpg', '/records/mr-bungle-california/5.jpg'], false, '2026-11-02', 2, 0, false, false, '{"label":"Rhino / Warner Records","country":"US","barcode":"081227809591","discogsUrl":"https://www.discogs.com/release/35370811-Mr-Bungle-California","vinylColor":"Ruby Translucent (rojo rubí translúcido)","editionYear":2025,"specialEdition":"Rocktober 2025, reedición remasterizada, primera reedición en vinilo norteamericana desde 2010","extras":["Bonus track \"Gnosterces\""]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- DIIV - Frog In Boiling Water
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('DIIV', 'Frog In Boiling Water', 72000, 'Nuevo', null, 'Rock', ARRAY['Shoegaze', 'Indie Rock'], 2024, 'Cuarto álbum de DIIV, de 2024, con "Brown Paper Bag", "Raining On Your Pillow" y el tema que da título al disco. Edición estándar de Fantasy Records en vinilo negro, con folleto de 6 páginas con arte, letras y créditos. Sellado de fábrica.', ARRAY['/records/diiv-frog-in-boiling-water/1.jpg', '/records/diiv-frog-in-boiling-water/2.jpg', '/records/diiv-frog-in-boiling-water/3.jpg'], false, '2026-11-02', null, 1, false, false, '{"label":"Fantasy Records","country":"US","barcode":"888072593312","discogsUrl":"https://www.discogs.com/release/30779685-DIIV-Frog-In-Boiling-Water","editionYear":2024,"extras":["Folleto de 6 páginas con arte, letras y créditos"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Daft Punk - Discovery
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Daft Punk', 'Discovery', 96000, 'Nuevo', null, 'Electrónica', ARRAY['French House', 'Electro'], 2001, 'Segundo álbum de Daft Punk, de 2001, con "One More Time", "Digital Love" y "Harder, Better, Faster, Stronger". Reedición de 2023 en doble LP con funda gatefold y fundas interiores impresas de acabado brillante, prensada en Alemania. Sellado de fábrica.', ARRAY['/records/daft-punk-discovery/1.jpg', '/records/daft-punk-discovery/2.jpg', '/records/daft-punk-discovery/3.jpg', '/records/daft-punk-discovery/4.jpg'], false, '2026-11-02', 2, 2, false, false, '{"label":"ADA","country":"Alemania","barcode":"0190296617164","discogsUrl":"https://www.discogs.com/release/29277010-Daft-Punk-Discovery","editionYear":2023,"isGatefold":true,"specialEdition":"Reedición, doble LP, prensado en Alemania","extras":["Fundas interiores impresas"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Rush - Moving Pictures
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Rush', 'Moving Pictures', 84000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock', 'Hard Rock'], 1981, 'Octavo álbum de Rush, de 1981, con "Tom Sawyer", "Red Barchetta", "YYZ" y "Limelight". Reedición de 2015 de Mercury / Anthem en vinilo de 180 gramos, con masterización DMM en Abbey Road, prensada en EE.UU. Sellado de fábrica.', ARRAY['/records/rush-moving-pictures/1.jpg', '/records/rush-moving-pictures/2.jpg', '/records/rush-moving-pictures/3.jpg', '/records/rush-moving-pictures/4.jpg', '/records/rush-moving-pictures/5.jpg'], false, '2026-11-02', null, 1, false, false, '{"label":"Mercury / Anthem / UMe","country":"US","barcode":"602547118080","discogsUrl":"https://www.discogs.com/release/32398197-Rush-Moving-Pictures","editionYear":2015,"specialEdition":"Reedición remasterizada, 180 gramos, masterización DMM en Abbey Road","extras":["Inserto con letras y créditos"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Godspeed You! Black Emperor - Slow Riot for New Zero Kanada
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Godspeed You! Black Emperor', 'Slow Riot for New Zero Kanada', 72000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 1999, 'EP de Godspeed You! Black Emperor de 1999, con "Moya" y "BBF3", y el diálogo grabado en una vereda de Providence. Reedición de Constellation en vinilo de 180 gramos, prensada en Canadá, con funda interior impresa y un inserto serigrafiado. Sellado de fábrica.', ARRAY['/records/godspeed-slow-riot-for-new-zero-kanada/1.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/2.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/3.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/4.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/5.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/6.jpg', '/records/godspeed-slow-riot-for-new-zero-kanada/7.jpg'], false, '2026-11-02', null, 1, false, false, '{"label":"Constellation","country":"Canadá","barcode":"666561000615","discogsUrl":"https://www.discogs.com/release/20492698-Godspeed-You-Black-Emperor-Slow-Riot-For-New-Zero-Kanada-EP","specialEdition":"Reedición, 180 gramos, 12\" EP a 45 y 33 RPM","extras":["Funda interior impresa","Inserto serigrafiado"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Godspeed You! Black Emperor - G_d's Pee AT STATE'S END!
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Godspeed You! Black Emperor', 'G_d''s Pee AT STATE''S END!', 75000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 2021, 'Álbum de Godspeed You! Black Emperor de 2021, con "A Military Alphabet" y "Fire at Static Valley", grabado en vivo en el hotel2tango. Edición de Constellation en LP de 180 gramos más EP de 10", con funda gatefold, fundas interiores impresas y código de descarga.', ARRAY['/records/godspeed-gods-pee-at-states-end/1.jpg', '/records/godspeed-gods-pee-at-states-end/2.jpg', '/records/godspeed-gods-pee-at-states-end/3.jpg'], false, '2026-11-02', 2, 0, false, false, '{"label":"Constellation","country":"Canadá","barcode":"666561015619","discogsUrl":"https://www.discogs.com/release/18068767-Godspeed-You-Black-Emperor-G_ds-Pee-At-States-End","editionYear":2021,"isGatefold":true,"specialEdition":"LP de 180 gramos + EP de 10\"","extras":["Fundas interiores impresas","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Flipper - Album - Generic Flipper
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Flipper', 'Album - Generic Flipper', 92000, 'Nuevo', null, 'Rock', ARRAY['Punk', 'Noise Rock'], 1982, 'Debut de Flipper, de 1982, la banda punk de San Francisco de bajos densos y letras sarcásticas, con "Sex Bomb" y "Ever". Reedición limitada de 2026 de Superior Viaduct en vinilo Transparent Yellow, con notas de Simon Reynolds, hoja con fotos de la banda y letras. Sellado de fábrica.', ARRAY['/records/flipper-generic-flipper/1.jpg', '/records/flipper-generic-flipper/2.jpg', '/records/flipper-generic-flipper/3.jpg', '/records/flipper-generic-flipper/4.jpg'], false, '2026-11-02', null, 0, false, false, '{"label":"Superior Viaduct","country":"US","barcode":"850051035069","discogsUrl":"https://www.discogs.com/release/37032210-Flipper-Album-Generic-Flipper","vinylColor":"Transparent Yellow (amarillo transparente)","editionYear":2026,"specialEdition":"Reedición, edición limitada","extras":["Notas de Simon Reynolds","Hoja con fotos de la banda","Inserto con letras y créditos"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
