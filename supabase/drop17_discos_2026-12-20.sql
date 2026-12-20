-- Larks Records -- Drop 20/12/2026: discos que llegaron (en stock) y agotados que se muestran en la web (9 discos).
-- Stock = disponible real. Se puede correr completo y repetir sin problema (upsert por artista + album).

-- A Tribe Called Quest - Midnight Marauders
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('A Tribe Called Quest', 'Midnight Marauders', 73000, 'Nuevo', null, 'Hip-Hop', ARRAY['Boom Bap', 'Conscious', 'Jazzy Hip-Hop'], 1993, 'Tercer álbum de A Tribe Called Quest, de 1993, con "Award Tour", "Electric Relaxation", "Oh My God" y "Lyrics to Go". Reedición europea de 2019 de Jive / Sony Music en LP. Sellado de fábrica.', ARRAY['/records/a-tribe-called-quest-midnight-marauders/1.jpg'], false, '2026-12-20', null, 2, false, false, '{"label":"Jive / Sony Music","country":"Europa","editionYear":2019,"barcode":"012414149015","discogsUrl":"https://www.discogs.com/release/14270021-A-Tribe-Called-Quest-Midnight-Marauders","specialEdition":"Reedición"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Nick Drake - Bryter Layter
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nick Drake', 'Bryter Layter', 80000, 'Nuevo', null, 'Folk', ARRAY['Folk Rock', 'Folk'], 1970, 'Segundo álbum de Nick Drake, de 1970, producido por Joe Boyd, con arreglos de Robert Kirby y la participación de John Cale y Richard Thompson, con "Hazey Jane I", "At the Chime of a City Clock", "One of These Things First" y "Northern Sky". Reedición de 2013 de Island (serie Back To Black) en LP de 180 gramos, con tapa texturada que reproduce la original y cortado de una copia en cinta del master.', ARRAY['/records/nick-drake-bryter-layter/1.jpg'], false, '2026-12-20', null, 0, false, false, '{"label":"Island Records","country":"Europa","editionYear":2013,"barcode":"602537347551","discogsUrl":"https://www.discogs.com/release/4635606-Nick-Drake-Bryter-Layter","specialEdition":"Serie Back To Black, 180 gramos, tapa texturada que reproduce la original","extras":["Cupón de descarga"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- King Krule - Man Alive!
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('King Krule', 'Man Alive!', 88000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Indie Rock'], 2020, 'Tercer álbum de King Krule, de 2020, con "Cellular", "(Don''t Let the Dragon) Draag On", "Stoned Again" y "Alone, Omen 3". Edición de True Panther Sounds / Matador en LP, con tapa gatefold, funda interior impresa e inserto de arte (esta edición no incluye el flexi disc). Sellado de fábrica.', ARRAY['/records/king-krule-man-alive/1.jpg'], false, '2026-12-20', null, 2, false, false, '{"label":"True Panther Sounds / Matador","country":"EE.UU.","editionYear":2020,"isGatefold":true,"barcode":"191403013312","discogsUrl":"https://www.discogs.com/release/14830842-King-Krule-Man-Alive","specialEdition":"LP en tapa gatefold, sin el flexi disc","extras":["Inserto con arte","Funda interior impresa"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Stone Roses - The Stone Roses
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Stone Roses', 'The Stone Roses', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock'], 1989, 'Álbum debut de The Stone Roses, de 1989, con "I Wanna Be Adored", "She Bangs the Drums", "Waterfall", "Made of Stone" e "I Am the Resurrection". Reedición de 2014 de Silvertone en LP, con las letras doradas en relieve del primer prensado británico. Sellado de fábrica.', ARRAY['/records/the-stone-roses-the-stone-roses/1.jpg'], false, '2026-12-20', null, 1, false, false, '{"label":"Silvertone Records","country":"Europa","editionYear":2014,"barcode":"888430419919","discogsUrl":"https://www.discogs.com/release/5581078-The-Stone-Roses-The-Stone-Roses","specialEdition":"Reedición con las letras doradas en relieve, igual que el primer prensado del Reino Unido"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Steven Wilson - The Raven That Refused to Sing (And Other Stories)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Steven Wilson', 'The Raven That Refused to Sing (And Other Stories)', 110000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock', 'Art Rock', 'Avant-garde Jazz'], 2013, 'Tercer álbum solista de Steven Wilson, de 2013, grabado con Guthrie Govan, Nick Beggs y Marco Minnemann, con "Luminol", "Drive Home", "The Holy Drinker", "The Pin Drop", "The Watchmaker" y "The Raven That Refused to Sing". Reedición de 2023 de Transmission Recordings en doble LP. Sellado de fábrica.', ARRAY['/records/steven-wilson-the-raven-that-refused-to-sing/1.jpg'], false, '2026-12-20', 2, 0, false, false, '{"label":"Transmission Recordings","country":"Europa","editionYear":2023,"barcode":"802644836218","discogsUrl":"https://www.discogs.com/release/26518511-Steven-Wilson-The-Raven-That-Refused-To-Sing-And-Other-Stories","specialEdition":"Reedición en doble LP"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Cardiacs - On Land and in the Sea
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Cardiacs', 'On Land and in the Sea', 92000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock', 'Synth-pop', 'Avantgarde'], 1989, 'Álbum de Cardiacs, de 1989, grabado en el estudio The Slaughterhouse, en Yorkshire, durante el verano y el otoño de 1988. Reedición remasterizada de 2025 de The Alphabet Business Concern en LP de vinilo azul, con libreto de 8 páginas con letras y código de descarga.', ARRAY['/records/cardiacs-on-land-and-in-the-sea/1.jpg'], false, '2026-12-20', null, 0, false, false, '{"label":"The Alphabet Business Concern","country":"Reino Unido","editionYear":2025,"vinylColor":"Azul","barcode":"199350501722","discogsUrl":"https://www.discogs.com/release/34635511-Cardiacs-On-Land-And-In-The-Sea","specialEdition":"Reedición remasterizada en vinilo azul","extras":["Libreto de 8 páginas con letras y material extra","Código de descarga"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Michael Jackson - Invincible
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Michael Jackson', 'Invincible', 88000, 'Nuevo', null, 'Pop', ARRAY['Contemporary R&B', 'Neo Soul', 'New Jack Swing'], 2001, 'Décimo álbum de estudio de Michael Jackson, de 2001, con "You Rock My World", "Butterflies", "Cry" y "Heaven Can Wait". Edición del 25.º aniversario de 2026 de Epic / Legacy en doble LP de vinilo negro. Sellado de fábrica.', ARRAY['/records/michael-jackson-invincible/1.jpg', '/records/michael-jackson-invincible/2.jpg'], false, '2026-12-20', 2, 1, false, false, '{"label":"Epic / MJJ Music / Legacy","country":"Europa","editionYear":2026,"vinylColor":"Negro","barcode":"0199584636818","discogsUrl":"https://www.discogs.com/release/39010373-Michael-Jackson-Invincible","specialEdition":"Edición 25.º aniversario, doble LP"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Mogwai - Come On Die Young
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Mogwai', 'Come On Die Young', 89000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 1999, 'Segundo álbum de Mogwai, de 1999, grabado con Dave Fridmann en Tarbox Road Studios, con "Cody", "Christmas Steps", "Punk Rock/Puff Daddy/ANTICHRIST" y "Ex-Cowboy". Edición especial de 2026 de Chemikal Underground en doble LP de vinilo gris. Sellado de fábrica.', ARRAY['/records/mogwai-come-on-die-young/1.jpg'], false, '2026-12-20', 2, 0, false, false, '{"label":"Chemikal Underground","country":"Reino Unido, Europa y EE.UU.","editionYear":2026,"vinylColor":"Gris","barcode":"5063176129017","discogsUrl":"https://www.discogs.com/release/38877624-Mogwai-Come-On-Die-Young","specialEdition":"Edición especial, doble LP"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Björk - Debut
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Björk', 'Debut', 86000, 'Nuevo', null, 'Electrónica', ARRAY['Leftfield', 'House'], 1993, 'Álbum debut solista de Björk, de 1993, producido por Nellee Hooper, con "Human Behaviour", "Crying", "Venus as a Boy", "Big Time Sensuality" y "Come to Me". Reedición de 2023 de One Little Independent en LP, prensada en Alemania por Polydor. Sellado de fábrica.', ARRAY['/records/bjork-debut/1.jpg'], false, '2026-12-20', null, 1, false, false, '{"label":"One Little Independent Records","country":"Reino Unido, Europa y EE.UU.","editionYear":2023,"barcode":"5016958018818","specialEdition":"Reedición, prensada en Alemania por Polydor"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Verificacion: tienen que salir 9 filas.
select artist, album, price, stock from records where created_at = '2026-12-20' order by artist, album;
