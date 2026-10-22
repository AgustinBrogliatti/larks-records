-- Larks Records -- fotos y fichas nuevas (21/10/2026). Datos de edicion segun Discogs; precio y stock segun el Excel.
--   * Fotos: Stereolab - Dots And Loops y Miles Davis - Bitches Brew suman una portada nueva en el puesto 1 (las anteriores pasan al 2 en adelante).
--   * Fotos propias nuevas: Depeche Mode - Music For The Masses y Yo La Tengo - I Can Hear The Heart Beating As One (reemplazan la anterior).
--   * Discos nuevos en el catalogo: Stereolab - Instant Holograms On Metal Film, Stereolab - Mars Audiac Quintet y Angelo Badalamenti - Music From Twin Peaks.
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/stereolab-dots-and-loops/1.jpg', '/records/stereolab-dots-and-loops/2.jpg', '/records/stereolab-dots-and-loops/3.jpg', '/records/stereolab-dots-and-loops/4.jpg', '/records/stereolab-dots-and-loops/5.jpg'], price = 96000, stock = 3 where artist = 'Stereolab' and album = 'Dots And Loops';
update records set images = ARRAY['/records/miles-bitches-brew/1.jpg', '/records/miles-bitches-brew/2.jpg', '/records/miles-bitches-brew/3.jpg', '/records/miles-bitches-brew/4.jpg', '/records/miles-bitches-brew/5.jpg'], price = 90000, stock = 1 where artist = 'Miles Davis' and album = 'Bitches Brew';
update records set images = ARRAY['/records/depeche-mode-music-for-the-masses/1.jpg', '/records/depeche-mode-music-for-the-masses/2.jpg', '/records/depeche-mode-music-for-the-masses/3.jpg'], price = 82000, stock = 1 where artist = 'Depeche Mode' and album = 'Music For The Masses';
update records set images = ARRAY['/records/yo-la-tengo-heart-beating/1.jpg', '/records/yo-la-tengo-heart-beating/2.jpg', '/records/yo-la-tengo-heart-beating/3.jpg'], price = 90000, stock = 2, description = 'Uno de los discos más queridos de Yo La Tengo, de 1997: indie rock sensible y expansivo, con "Autumn Sweater" y "Sugarcube" entre sus canciones más recordadas. Reedición en doble LP de Matador (2019). Sellado de fábrica.', edition_details = '{"label": "Matador", "country": "Europa", "barcode": "744861022206", "discogsUrl": "https://www.discogs.com/release/14309427-Yo-La-Tengo-I-Can-Hear-The-Heart-Beating-As-One", "editionYear": 2019}', disc_count = 2, pre_order = false, coming_soon = false where artist = 'Yo La Tengo' and album = 'I Can Hear the Heart Beating as One';

-- Stereolab - Instant Holograms On Metal Film
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Stereolab', 'Instant Holograms On Metal Film', 90000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Experimental', 'Post Rock'], 2025, 'Álbum de 2025 de Stereolab, con "Aerial Troubles", "Melodie Is a Wound" e "If You Remember I Forgot How to Dream". Doble LP en vinilo negro con funda gatefold, editado por Duophonic Ultra High Frequency Disks y Warp Records. Sellado de fábrica.', ARRAY['/records/stereolab-instant-holograms/1.jpg', '/records/stereolab-instant-holograms/2.jpg', '/records/stereolab-instant-holograms/3.jpg', '/records/stereolab-instant-holograms/4.jpg', '/records/stereolab-instant-holograms/5.jpg'], false, '2026-10-21', 2, 2, false, false, '{"label": "Duophonic Ultra High Frequency Disks / Warp Records", "country": "UK y Europa", "barcode": "5056818801013", "discogsUrl": "https://www.discogs.com/release/34050637-Stereolab-Instant-Holograms-On-Metal-Film", "isGatefold": true, "editionYear": 2025, "specialEdition": "Vinilo negro, doble LP"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Stereolab - Mars Audiac Quintet
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Stereolab', 'Mars Audiac Quintet', 98000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Experimental'], 1994, 'Tercer álbum de Stereolab, de 1994, con "Ping Pong", "Wow and Flutter" y "Three-Dee Melodie", entre el motorik, el pop retrofuturista y los sintetizadores analógicos. Reedición remasterizada en doble LP de 2025. Sellado de fábrica.', ARRAY['/records/stereolab-mars-audiac-quintet/1.jpg', '/records/stereolab-mars-audiac-quintet/2.jpg', '/records/stereolab-mars-audiac-quintet/3.jpg'], false, '2026-10-21', 2, 1, false, false, '{"label": "Duophonic Ultra High Frequency Disks / Warp Records", "country": "UK y Europa", "barcode": "5056818800375", "discogsUrl": "https://www.discogs.com/release/33267531-Stereolab-Mars-Audiac-Quintet", "editionYear": 2025, "specialEdition": "Remasterizado"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Angelo Badalamenti - Music From Twin Peaks
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Angelo Badalamenti', 'Music From Twin Peaks', 82000, 'Nuevo', null, 'Jazz', ARRAY['Soundtrack', 'Score', 'Ambient'], 1990, 'La banda sonora original de la serie de David Lynch, compuesta por Angelo Badalamenti: "Twin Peaks Theme", "Laura Palmer''s Theme" y "Falling", con la voz de Julee Cruise. Reedición en vinilo de 180 gramos de Warner Records (2020). Sellado de fábrica.', ARRAY['/records/angelo-badalamenti-music-from-twin-peaks/1.jpg', '/records/angelo-badalamenti-music-from-twin-peaks/2.jpg', '/records/angelo-badalamenti-music-from-twin-peaks/3.jpg'], false, '2026-10-21', null, 1, false, false, '{"label": "Warner Records", "country": "USA y Europa", "barcode": "081227940300", "discogsUrl": "https://www.discogs.com/release/15908168-Angelo-Badalamenti-Music-From-Twin-Peaks", "editionYear": 2020, "specialEdition": "180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
