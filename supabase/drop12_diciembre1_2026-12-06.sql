-- Larks Records -- Drop de diciembre 1 (fecha 6/12/2026): Alice In Chains - Jar of Flies, Aphex Twin - Drukqs, Bjork - Homogenic y Post,
-- Black Country, New Road - Ants From Up There, Boris - Dronevil, The Gun Club - Miami, PJ Harvey - Is This Desire?, Polvo - Today's Active Lifestyles,
-- Television - Marquee Moon, This Heat - Health & Efficiency (agotado). Tambien actualiza Frank Zappa - Over-Nite Sensation (precio, stock, fotos y
-- sin preventa) y Sonic Youth - Goo (agotado, fotos y edicion nuevas). Precio y stock segun el Excel; fichas segun Discogs.
-- Se puede correr completo y repetir sin problema (upsert por artista + album).

-- Alice In Chains - Jar of Flies
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Alice In Chains', 'Jar of Flies', 72000, 'Nuevo', null, 'Rock', ARRAY['Grunge', 'Alternative Rock'], 1994, 'EP de Alice In Chains, de 1994, el primer EP en debutar en el primer puesto del Billboard 200, con "No Excuses", "I Stay Away", "Nutshell" y "Rotten Apple". Reedición de 2024 de Columbia / Legacy, remasterizada y prensada en United Record Pressing. Sellado de fábrica.', ARRAY['/records/alice-in-chains-jar-of-flies/1.jpg', '/records/alice-in-chains-jar-of-flies/2.jpg', '/records/alice-in-chains-jar-of-flies/3.jpg', '/records/alice-in-chains-jar-of-flies/4.jpg'], false, '2026-12-06', null, 2, false, false, '{"label":"Columbia / Legacy","country":"US","barcode":"196588003714","editionYear":2024,"discogsUrl":"https://www.discogs.com/release/30106898-Alice-In-Chains-Jar-Of-Flies","specialEdition":"Reedición, remasterizado, prensado en United Record Pressing"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Aphex Twin - Drukqs
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Aphex Twin', 'Drukqs', 154000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Experimental', 'Drum n Bass'], 2001, 'Álbum doble de Aphex Twin, de 2001, que alterna piezas de piano preparado con IDM y drum n bass, con "Avril 14th", "Jynweythek Ylow" y "Taking Control". Reedición de 2026 de Warp en cuatro LP (dos a 45 RPM y dos a 33 ⅓ RPM), con tapa doble (gatefold) y fundas interiores de papel negro. Sellado de fábrica.', ARRAY['/records/aphex-twin-drukqs/1.jpg', '/records/aphex-twin-drukqs/2.jpg', '/records/aphex-twin-drukqs/3.jpg', '/records/aphex-twin-drukqs/4.jpg'], false, '2026-12-06', 4, 1, false, false, '{"label":"Warp Records","country":"Mundial","barcode":"5056818810046","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38946505-Aphex-Twin-Drukqs","specialEdition":"Reedición, 4 LP (2 a 45 RPM y 2 a 33 ⅓ RPM)","isGatefold":true,"extras":["Fundas interiores de papel negro"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Björk - Homogenic
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Björk', 'Homogenic', 88000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Synth-pop'], 1997, 'Tercer álbum de Björk, de 1997, producido junto a Mark Bell, con "Jóga", "Bachelorette", "Hunter" y "All Is Full of Love". Reedición de 2015 de One Little Indian en LP de 180 gramos, con funda interior impresa. Sellado de fábrica.', ARRAY['/records/bjork-homogenic/1.jpg', '/records/bjork-homogenic/2.jpg', '/records/bjork-homogenic/3.jpg'], false, '2026-12-06', null, 1, false, false, '{"label":"One Little Indian","country":"UK","barcode":"5016958032913","editionYear":2015,"discogsUrl":"https://www.discogs.com/release/19212076-Björk-Homogenic","specialEdition":"Reedición, 180 gramos","extras":["Funda interior impresa"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Björk - Post
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Björk', 'Post', 86000, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop', 'Downtempo', 'Synth-pop'], 1995, 'Segundo álbum de Björk, de 1995, con "Army of Me", "Hyper-Ballad", "Isobel" y "It''s Oh So Quiet". Reedición de 2022 de One Little Independent en LP de 180 gramos, negro estándar. Sellado de fábrica.', ARRAY['/records/bjork-post/1.jpg', '/records/bjork-post/2.jpg', '/records/bjork-post/3.jpg'], false, '2026-12-06', null, 3, false, false, '{"label":"One Little Independent","country":"UK","barcode":"5016958041618","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/26232848-Björk-Post","specialEdition":"Reedición, 180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Black Country, New Road - Ants From Up There
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Black Country, New Road', 'Ants From Up There', 92000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Post-Rock', 'Alternative Rock'], 2022, 'Segundo álbum de Black Country, New Road, de 2022, el último con Isaac Wood en la voz, con "Concorde", "Bread Song", "Chaos Space Marine" y "Basketball Shoes". Doble LP de 140 gramos en tapa doble (gatefold), con fundas interiores de papel negro y libreto de 20 páginas con letras. Sellado de fábrica.', ARRAY['/records/black-country-new-road-ants-from-up-there/1.jpg', '/records/black-country-new-road-ants-from-up-there/2.jpg', '/records/black-country-new-road-ants-from-up-there/3.jpg', '/records/black-country-new-road-ants-from-up-there/4.jpg', '/records/black-country-new-road-ants-from-up-there/5.jpg', '/records/black-country-new-road-ants-from-up-there/6.jpg'], false, '2026-12-06', 2, 1, false, false, '{"label":"Ninja Tune","country":"UK","barcode":"5054429151428","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/21933142-Black-Country-New-Road-Ants-From-Up-There","specialEdition":"Doble LP, 140 gramos","isGatefold":true,"extras":["Libreto de 20 páginas con letras","Fundas interiores de papel negro"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Boris - Dronevil -Example-
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Boris', 'Dronevil -Example-', 94000, 'Nuevo', null, 'Rock', ARRAY['Drone', 'Doom Metal', 'Dark Ambient'], 2005, 'Álbum de Boris, de 2005, de drone y ambient pesado, con "Loose x Red" y "Giddiness Throne x Evil Wave Form". Reedición de 2025 de Relapse Records por el 20° aniversario, en doble LP de vinilo gris metálico jaspeado (Gun Metal Gray Marble). Sellado de fábrica.', ARRAY['/records/boris-dronevil/1.jpg', '/records/boris-dronevil/2.jpg', '/records/boris-dronevil/3.jpg', '/records/boris-dronevil/4.jpg'], false, '2026-12-06', 2, 1, false, false, '{"label":"Relapse Records","country":"US","barcode":"781676761913","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35412835-Boris-Dronevil-Example-","specialEdition":"Reedición, 20° aniversario, doble LP, Gun Metal Gray Marble"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Gun Club - Miami
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Gun Club', 'Miami', 65000, 'Nuevo', null, 'Rock', ARRAY['Punk', 'Psychobilly', 'Blues Rock'], 1982, 'Segundo álbum de The Gun Club, de 1982, producido por Chris Stein de Blondie, con "Carry Home", "Like Calling Up Thunder", "Run Through the Jungle" y "Sleeping in Blood City". Reedición remasterizada de 2026 de Blixa Sounds en LP, con sticker amarillo en la tapa y letras impresas. Sellado de fábrica.', ARRAY['/records/the-gun-club-miami/1.jpg', '/records/the-gun-club-miami/2.jpg', '/records/the-gun-club-miami/3.jpg', '/records/the-gun-club-miami/4.jpg'], false, '2026-12-06', null, 2, false, false, '{"label":"Blixa Sounds","country":"US","barcode":"850947008986","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/37788825-The-Gun-Club-Miami","specialEdition":"Reedición, remasterizado","extras":["Letras impresas"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- PJ Harvey - Is This Desire?
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('PJ Harvey', 'Is This Desire?', 78000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Art Rock'], 1998, 'Cuarto álbum de estudio de PJ Harvey, de 1998, producido por Flood, Head y la propia Harvey, con "A Perfect Day Elise", "The Wind", "Angelene" y "Electric Light". Reedición de 2021 de Island Records en LP de 180 gramos, con funda interior impresa con letras y créditos. Sellado de fábrica.', ARRAY['/records/pj-harvey-is-this-desire/1.jpg', '/records/pj-harvey-is-this-desire/2.jpg', '/records/pj-harvey-is-this-desire/3.jpg'], false, '2026-12-06', null, 1, false, false, '{"label":"Island Records","country":"Mundial","barcode":"602508985287","editionYear":2021,"discogsUrl":"https://www.discogs.com/release/17061660-P-J-Harvey-Is-This-Desire","specialEdition":"Reedición, 180 gramos","extras":["Funda interior impresa con letras y créditos"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Polvo - Today's Active Lifestyles
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Polvo', 'Today''s Active Lifestyles', 74000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Math Rock'], 1993, 'Álbum debut de Polvo, de 1993, pieza clave del math rock y el indie rock de Chapel Hill, con "Thermal Treasure", "Lazy Comet", "My Kimono" y "Tilebreaker". Reedición de 2020 de Merge Records en LP, con arte renovado y fotos inéditas del archivo de la banda, y código de descarga. Sellado de fábrica.', ARRAY['/records/polvo-todays-active-lifestyles/1.jpg', '/records/polvo-todays-active-lifestyles/2.jpg', '/records/polvo-todays-active-lifestyles/3.jpg', '/records/polvo-todays-active-lifestyles/4.jpg'], false, '2026-12-06', null, 1, false, false, '{"label":"Merge Records","country":"US","barcode":"673855004006","editionYear":2020,"discogsUrl":"https://www.discogs.com/release/14994021-Polvo-Todays-Active-Lifestyles","specialEdition":"Reedición, arte renovado","extras":["Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Television - Marquee Moon
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Television', 'Marquee Moon', 70000, 'Nuevo', null, 'Rock', ARRAY['New Wave', 'Alternative Rock', 'Post-Punk'], 1977, 'Álbum debut de Television, de 1977, con las guitarras entrelazadas de Tom Verlaine y Richard Lloyd, con "See No Evil", "Venus", "Marquee Moon" y "Prove It". Reedición de 2022 de Elektra / Rhino en LP de 180 gramos, con funda interior impresa con letras y foto de la banda. Sellado de fábrica.', ARRAY['/records/television-marquee-moon/1.jpg', '/records/television-marquee-moon/2.jpg', '/records/television-marquee-moon/3.jpg'], false, '2026-12-06', null, 3, false, false, '{"label":"Elektra / Rhino","country":"Europa","barcode":"081227971588","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/26144759-Television-Marquee-Moon","specialEdition":"Reedición, 180 gramos","extras":["Funda interior impresa con letras y foto de la banda"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- This Heat - Health & Efficiency
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('This Heat', 'Health & Efficiency', 65000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Experimental', 'Post-Punk'], 1980, 'EP de This Heat, de 1980, con "Health and Efficiency" y "Graphic / Varispeed". Reedición de 2026 de Superior Viaduct en 12" a 45 RPM. Sellado de fábrica.', ARRAY['/records/this-heat-health-and-efficiency/1.jpg', '/records/this-heat-health-and-efficiency/2.jpg', '/records/this-heat-health-and-efficiency/3.jpg', '/records/this-heat-health-and-efficiency/4.jpg', '/records/this-heat-health-and-efficiency/5.jpg'], false, '2026-12-06', null, 0, false, false, '{"label":"Superior Viaduct","country":"US","barcode":"850051035151","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38714799-This-Heat-Health-And-Efficiency","specialEdition":"Reedición, EP de 12\" a 45 RPM"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Frank Zappa - Over-Nite Sensation
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Frank Zappa', 'Over-Nite Sensation', 82000, 'Nuevo', null, 'Rock', ARRAY['Fusion', 'Hard Rock'], 1973, 'Uno de los discos más populares de Frank Zappa, con "Dinah-Moe Humm" y "Montana". Sellado de fábrica.', ARRAY['/records/zappa-over-nite/1.jpg', '/records/zappa-over-nite/2.jpg', '/records/zappa-over-nite/3.jpg'], false, '2026-12-06', null, 1, false, false, '{"editionYear":2013,"label":"Zappa Records","discogsUrl":"https://www.discogs.com/release/4657419-Frank-Zappa-Over-Nite-Sensation","country":"Europa","barcode":"824302385012","isGatefold":true,"specialEdition":"180 gramos, remasterizado","extras":["Póster desplegable de 24x12\""]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Sonic Youth - Goo
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'Goo', 75000, 'Nuevo', null, 'Rock', ARRAY['Noise Rock', 'Indie Rock', 'Experimental'], 1990, 'Sexto álbum de Sonic Youth, de 1990, con tapa ilustrada por Raymond Pettibon, con "Kool Thing" (con Chuck D en los coros), "Dirty Boots", "Mary-Christ" y "Tunic (Song for Karen)". Reedición de 2015 de DGC en LP. Sellado de fábrica.', ARRAY['/records/sonic-youth-goo/1.jpg', '/records/sonic-youth-goo/2.jpg', '/records/sonic-youth-goo/3.jpg'], false, '2026-08-05', null, 0, false, false, '{"label":"DGC","country":"Europa","barcode":"602547349415","editionYear":2015,"discogsUrl":"https://www.discogs.com/release/15481542-Sonic-Youth-Goo","specialEdition":"Reedición"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Verificacion: tienen que salir 13 filas.
select artist, album, price, stock, pre_order from records where created_at = '2026-12-06' or (artist, album) in (('Sonic Youth','Goo'),('Frank Zappa','Over-Nite Sensation')) order by artist, album;
