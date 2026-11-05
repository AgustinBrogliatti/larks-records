-- Larks Records -- drop 11, parte 2 (A: agotados y repetidos, publicados antes de la feria), 5/11/2026.
-- Fotos nuevas; precio y stock segun el Excel; fichas segun Discogs.
--   * Discos nuevos: Sonic Youth - Murray Street, Nine Inch Nails - The Downward Spiral, Godspeed You! Black Emperor - Allelujah! Don't Bend! Ascend!, Deep Purple - Machine Head, Boards of Canada - Inferno.
--   * Ya existentes: Moby - Play, Swans - To Be Kind (fotos, precio, stock y ficha; los que estaban "a pedido" pasan a stock).
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/moby-play/1.jpg', '/records/moby-play/2.jpg', '/records/moby-play/3.jpg'], created_at = '2026-11-05', price = 110000, stock = 1, description = 'El disco que catapultó a Moby al mainstream, mezclando samples de blues y gospel de campo (Alan Lomax) con producción electrónica e himnos como "Porcelain", "Natural Blues" y "Honey". Reedición de 2022 de Mute / BMG en doble LP de 180 gramos, prensada en Francia, con dos fundas interiores impresas. Sellado de fábrica.', edition_details = '{"editionYear":2022,"label":"Mute / BMG","discogsUrl":"https://www.discogs.com/release/25028983-Moby-Play","country":"Europa","barcode":"5016025311729","specialEdition":"Reedición, 180 gramos, prensada en Francia","extras":["Dos fundas interiores impresas"]}' where artist = 'Moby' and album = 'Play';
update records set images = ARRAY['/records/swans-to-be-kind/1.jpg', '/records/swans-to-be-kind/2.jpg', '/records/swans-to-be-kind/3.jpg'], created_at = '2026-11-05', price = 98000, stock = 0, pre_order = false, description = 'Álbum de Swans de 2014, uno de los más aclamados de su segunda era: rock experimental extremo en triple LP, con "Screen Shot", "Bring the Sun / Toussaint L''Ouverture" y "Oxygen". Edición original de Young God Records, con póster. Sellado de fábrica.', edition_details = '{"editionYear":2014,"label":"Young God Records","discogsUrl":"https://www.discogs.com/release/11653985-Swans-To-Be-Kind","country":"US","barcode":"658457004616","extras":["Póster"]}' where artist = 'Swans' and album = 'To Be Kind';

-- Sonic Youth - Murray Street
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'Murray Street', 70000, 'Nuevo', null, 'Rock', ARRAY['Noise Rock', 'Alternative Rock'], 2002, 'Álbum de Sonic Youth de 2002, grabado en su estudio de Murray Street, en Manhattan, con "The Empty Page", "Disconnection Notice" y "Karen Revisited". Un disco de guitarras entrelazadas y más luminoso que el del período anterior. Reedición europea de 2016 de DGC / Universal Music en vinilo de 180 gramos, con funda gatefold y código de descarga. Sellado de fábrica.', ARRAY['/records/sonic-youth-murray-street/1.jpg', '/records/sonic-youth-murray-street/2.jpg', '/records/sonic-youth-murray-street/3.jpg'], false, '2026-11-05', null, 1, false, false, '{"label":"DGC / Universal Music","country":"Europa","barcode":"602547491824","editionYear":2016,"discogsUrl":"https://www.discogs.com/release/8784896-Sonic-Youth-Murray-Street","isGatefold":true,"specialEdition":"Reedición, 180 gramos","extras":["Código de descarga MP3"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Nine Inch Nails - The Downward Spiral
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nine Inch Nails', 'The Downward Spiral', 92000, 'Nuevo', null, 'Rock', ARRAY['Industrial Rock', 'Alternative Rock'], 1994, 'Segundo álbum de Nine Inch Nails, de 1994, con "Closer", "Hurt" y "March of the Pigs", uno de los discos más influyentes del rock industrial. Definitive Edition de 2017 de Nothing / Interscope: doble LP de 180 gramos con audio remasterizado, preparado por Trent Reznor y el director de arte John Crawford, con arte remasterizado. Sellado de fábrica.', ARRAY['/records/nine-inch-nails-the-downward-spiral/1.jpg', '/records/nine-inch-nails-the-downward-spiral/2.jpg', '/records/nine-inch-nails-the-downward-spiral/3.jpg', '/records/nine-inch-nails-the-downward-spiral/4.jpg'], false, '2026-11-05', 2, 0, false, false, '{"label":"Interscope Records / Nothing Records","country":"US","barcode":"602557142785","editionYear":2017,"discogsUrl":"https://www.discogs.com/release/10672744-Nine-Inch-Nails-The-Downward-Spiral","isGatefold":true,"specialEdition":"Definitive Edition, remasterizada en 2017, 180 gramos","extras":["Dos fundas interiores impresas con letras y créditos","Libreto de 12 páginas","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Godspeed You! Black Emperor - Allelujah! Don't Bend! Ascend!
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Godspeed You! Black Emperor', 'Allelujah! Don''t Bend! Ascend!', 80000, 'Nuevo', null, 'Rock', ARRAY['Post Rock', 'Experimental'], 2012, 'Álbum de Godspeed You! Black Emperor de 2012, el primero tras su regreso, con "Mladic" y "We Drift Like Worried Fire". Repress de 2018 de Constellation en LP de 180 gramos con funda gatefold, single de 7", póster plegado de 12" x 48" y código de descarga. Sellado de fábrica.', ARRAY['/records/godspeed-allelujah-dont-bend-ascend/1.jpg', '/records/godspeed-allelujah-dont-bend-ascend/2.jpg', '/records/godspeed-allelujah-dont-bend-ascend/3.jpg'], false, '2026-11-05', null, 0, false, false, '{"label":"Constellation","country":"US y Canadá","barcode":"666561008116","editionYear":2018,"discogsUrl":"https://www.discogs.com/release/21560812-Godspeed-You-Black-Emperor-Allelujah-Dont-Bend-Ascend","isGatefold":true,"specialEdition":"Repress, LP de 180 gramos con 7\" y póster","extras":["Single de 7\" a 45 RPM","Póster plegado de 12\" x 48\"","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Deep Purple - Machine Head
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Deep Purple', 'Machine Head', 74000, 'Nuevo', null, 'Rock', ARRAY['Hard Rock'], 1972, 'Sexto álbum de Deep Purple, de 1972, con "Highway Star", "Smoke on the Water" y "Space Truckin''", una de las piedras fundacionales del hard rock. Reedición remasterizada de 2019 de Warner Records en vinilo de 180 gramos, con funda gatefold y póster desplegable con letras. Sellado de fábrica.', ARRAY['/records/deep-purple-machine-head/1.jpg', '/records/deep-purple-machine-head/2.jpg', '/records/deep-purple-machine-head/3.jpg'], false, '2026-11-05', null, 0, false, false, '{"label":"Warner Records","country":"US","barcode":"081227562212","editionYear":2019,"discogsUrl":"https://www.discogs.com/release/19448326-Deep-Purple-Machine-Head","isGatefold":true,"specialEdition":"Reedición remasterizada, 180 gramos","extras":["Póster desplegable de 12\" x 24\" con letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Boards of Canada - Inferno
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Boards of Canada', 'Inferno', 96000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Ambient'], 2026, 'Nuevo álbum de Boards of Canada, de 2026, grabado por Mike Sandison y Marcus Eoin en su estudio Hexagon Sun y masterizado por Matt Colton en Metropolis Studios, de Londres. Doble LP negro editado por Warp Records, con funda gatefold y fundas interiores impresas. Sellado de fábrica.', ARRAY['/records/boards-of-canada-inferno/1.jpg', '/records/boards-of-canada-inferno/2.jpg', '/records/boards-of-canada-inferno/3.jpg'], false, '2026-11-05', 2, 1, false, false, '{"label":"Warp Records / Music70","country":"Canadá","barcode":"5056818807435","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/37470963-Boards-Of-Canada-Inferno","vinylColor":"Negro","isGatefold":true,"extras":["Fundas interiores impresas"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
