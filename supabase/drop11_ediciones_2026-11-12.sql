-- Larks Records -- Drop 11, 6 discos nuevos (12/11/2026): Dirty (reedicion 2015), Spiderland, XO, Either/Or, In Rainbows y Spirit Of Eden.
-- Fichas segun Discogs. Se puede correr completo y repetir sin problema.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'Dirty (Nuevo)', 90000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Noise Rock', 'Indie Rock'], 1992, 'Sexto álbum de Sonic Youth, de 1992, producido junto a Butch Vig y mezclado por Andy Wallace, con "Sugar Kane", "Drunken Butterfly" y "Youth Against Fascism". Tapa con arte de Mike Kelley. Reedición de 2015 de Geffen en doble LP de 180 gramos, remasterizada, con dos hojas impresas de 12x12". Sellado de fábrica.', ARRAY['/records/sonic-youth-dirty-2015/1.jpg', '/records/sonic-youth-dirty-2015/2.jpg', '/records/sonic-youth-dirty-2015/3.jpg', '/records/sonic-youth-dirty-2015/4.jpg'], false, '2026-11-12', 2, 1, false, false, '{"label":"DGC / Geffen","country":"Canadá","barcode":"602547349354","editionYear":2015,"discogsUrl":"https://www.discogs.com/release/12989759-Sonic-Youth-Dirty","specialEdition":"Reedición, 180 gramos","extras":["Dos hojas impresas de 12x12\""]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Slint', 'Spiderland', 78000, 'Nuevo', null, 'Rock', ARRAY['Post Rock', 'Math Rock', 'Alternative Rock'], 1991, 'Segundo álbum de Slint, de 1991, grabado en 1990 con Brian Paulson y piedra fundacional del post rock y el math rock. Con "Breadcrumb Trail", "Nosferatu Man" y "Good Morning, Captain". Reedición de 2023 de Touch and Go en LP de 180 gramos, fabricado con material reciclable sin PVC ni ftalatos. Sellado de fábrica.', ARRAY['/records/slint-spiderland/1.jpg', '/records/slint-spiderland/2.jpg', '/records/slint-spiderland/3.jpg'], false, '2026-11-12', null, 2, false, false, '{"label":"Touch and Go","country":"US","barcode":"036172076413","editionYear":2023,"discogsUrl":"https://www.discogs.com/release/30638725-Slint-Spiderland","specialEdition":"Reedición, 180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Elliott Smith', 'XO', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock'], 1998, 'Cuarto álbum de Elliott Smith, de 1998, producido junto a Tom Rothrock y Rob Schnapf, con "Sweet Adeline", "Waltz #2 (XO)", "Baby Britain" y "Bled White". Reedición de 2017 de Geffen / UMe en LP, prensada en Europa. Sellado de fábrica.', ARRAY['/records/elliott-smith-xo/1.jpg', '/records/elliott-smith-xo/2.jpg', '/records/elliott-smith-xo/3.jpg'], false, '2026-11-12', null, 1, false, false, '{"label":"Geffen / UMe","country":"Europa","barcode":"602557283518","editionYear":2017,"discogsUrl":"https://www.discogs.com/release/10310993-Elliott-Smith-XO","specialEdition":"Reedición"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Elliott Smith', 'Either/Or', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Lo-Fi', 'Acoustic'], 1997, 'Tercer álbum de Elliott Smith, de 1997, el que lo dio a conocer, con "Speed Trials", "Between the Bars", "Angeles" y "Say Yes". Reedición de Kill Rock Stars en LP. Sellado de fábrica.', ARRAY['/records/elliott-smith-either-or/1.jpg', '/records/elliott-smith-either-or/2.jpg', '/records/elliott-smith-either-or/3.jpg'], false, '2026-11-12', null, 1, false, false, '{"label":"Kill Rock Stars","barcode":"759656026956","discogsUrl":"https://www.discogs.com/release/30961471-Elliott-Smith-EitherOr","specialEdition":"Reedición"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Radiohead', 'In Rainbows', 94000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Art Rock'], 2007, 'Séptimo álbum de Radiohead, de 2007, con "15 Step", "Nude", "Weird Fishes/Arpeggi", "Reckoner" y "Jigsaw Falling Into Place". Reedición de 2016 de XL Recordings en LP, tapa mate y funda interior impresa con letras y créditos, prensada en República Checa. Sellado de fábrica.', ARRAY['/records/radiohead-in-rainbows/1.jpg', '/records/radiohead-in-rainbows/2.jpg', '/records/radiohead-in-rainbows/3.jpg'], false, '2026-11-12', null, 1, false, false, '{"label":"XL Recordings","country":"República Checa","barcode":"634904032418","editionYear":2016,"discogsUrl":"https://www.discogs.com/release/27572883-Radiohead-In-Rainbows","specialEdition":"Reedición","extras":["Funda interior con letras y créditos","Tarjeta de descarga digital"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Talk Talk', 'Spirit Of Eden', 75000, 'Nuevo', null, 'Rock', ARRAY['Post Rock', 'Ambient'], 1988, 'Tercer álbum de Talk Talk, de 1988, el giro hacia un sonido improvisado y atmosférico que influyó al post rock. Con "The Rainbow", "Inheritance" y "Wealth". Reedición de Parlophone en LP de 180 gramos con half-speed master, cortado por Matt Colton en Metropolis, con faja obi, prensada en Alemania. Sellado de fábrica.', ARRAY['/records/talk-talk-spirit-of-eden/1.jpg', '/records/talk-talk-spirit-of-eden/2.jpg', '/records/talk-talk-spirit-of-eden/3.jpg', '/records/talk-talk-spirit-of-eden/4.jpg', '/records/talk-talk-spirit-of-eden/5.jpg'], false, '2026-11-12', null, 1, false, false, '{"label":"Parlophone","country":"Alemania","barcode":"5021732635679","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/36313477-Talk-Talk-Spirit-Of-Eden","specialEdition":"Reedición, half-speed master, 180 gramos","extras":["Faja obi"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
