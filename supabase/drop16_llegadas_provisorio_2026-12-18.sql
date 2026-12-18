-- Larks Records -- Drop provisorio 18/12/2026: 11 discos recien llegados, con tapas genericas (se reemplazan por fotos propias cuando esten).
-- Stock = disponible real. Se puede correr completo y repetir sin problema (upsert por artista + album).

-- Geese - Getting Killed
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Geese', 'Getting Killed', 70000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Folk Rock', 'Experimental'], 2025, 'Tercer álbum de Geese, de 2025, con "Trinidad", "Cobra", "Husbands" y "Getting Killed". Edición de Partisan / Play It Again Sam en LP, en vinilo transparente, prensada en GZ Media (República Checa), con inserto de letras. Sellado de fábrica.', ARRAY['/records/geese-getting-killed/1.jpg', '/records/geese-getting-killed/2.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"Partisan / Play It Again Sam","country":"Europa","editionYear":2025,"vinylColor":"Transparente","discogsUrl":"https://www.discogs.com/release/35976535-Geese-Getting-Killed","specialEdition":"LP en vinilo transparente, prensado en GZ Media (República Checa)","extras":["Inserto con letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Sublime - 40oz. to Freedom
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sublime', '40oz. to Freedom', 86500, 'Nuevo', null, 'Rock', ARRAY['Ska Punk', 'Reggae'], 1992, 'Álbum debut de Sublime, de 1992, con "Waiting for My Ruca", "Smoke Two Joints", "Badfish" y "Date Rape". Reedición remasterizada de 2021 en doble LP (Skunk Records / Gasoline Alley / Geffen). Sellado de fábrica.', ARRAY['/records/sublime-40oz-to-freedom/1.jpg'], false, '2026-12-18', 2, 1, false, false, '{"label":"Gasoline Alley / Geffen","country":"EE.UU.","editionYear":2021,"barcode":"602547811554","discogsUrl":"https://www.discogs.com/release/17842102-Sublime-40oz-To-Freedom","specialEdition":"Reedición remasterizada, doble LP"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- David Bowie - Low
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Bowie', 'Low', 75000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Experimental', 'Ambient'], 1977, 'Álbum de David Bowie de 1977, el primero de su trilogía berlinesa junto a Brian Eno y Tony Visconti, con "Sound and Vision", "Be My Wife", "Always Crashing in the Same Car" y "Warszawa". Reedición remasterizada de Parlophone (2018) en LP de 180 gramos, con inserto. Sellado de fábrica.', ARRAY['/records/david-bowie-low/1.jpg'], false, '2026-12-18', null, 2, false, false, '{"label":"Parlophone","country":"Mundial","editionYear":2018,"barcode":"0190295842918","discogsUrl":"https://www.discogs.com/release/11704921-David-Bowie-Low","specialEdition":"Reedición remasterizada, 180 gramos","extras":["Inserto con perfil del disco"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Róisín Murphy - Hit Parade
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Róisín Murphy', 'Hit Parade', 89000, 'Nuevo', null, 'Electrónica', ARRAY['Nu-Disco', 'Balearic', 'Future Jazz'], 2023, 'Sexto álbum de Róisín Murphy, de 2023, producido por DJ Koze, con "What Not to Do", "CooCool", "The Universe" y "Hurtz So Bad". Edición de Ninja Tune en doble LP de 140 gramos con tapa gatefold, folleto de letras y código de descarga. Sellado de fábrica.', ARRAY['/records/roisin-murphy-hit-parade/1.jpg'], false, '2026-12-18', 2, 1, false, false, '{"label":"Ninja Tune","country":"Europa","editionYear":2023,"vinylColor":"Negro","isGatefold":true,"barcode":"5054429172973","discogsUrl":"https://www.discogs.com/release/28154968-R%C3%B3is%C3%ADn-Murphy-Hit-Parade","specialEdition":"Doble LP de 140 gramos","extras":["Folleto de letras","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Elliott Smith - Elliott Smith
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Elliott Smith', 'Elliott Smith', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Lo-Fi', 'Acoustic'], 1995, 'Segundo álbum de Elliott Smith, de 1995, con "Needle in the Hay", "Christian Brothers", "Southern Belle" y "Alphabet Town". Edición del 25.º aniversario de Kill Rock Stars (2021), remasterizada, en LP de vinilo violeta, exclusiva de tiendas independientes. Sellado de fábrica.', ARRAY['/records/elliott-smith-elliott-smith/1.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"Kill Rock Stars","country":"EE.UU.","editionYear":2021,"vinylColor":"Violeta (Deep Purple)","barcode":"759656024655","discogsUrl":"https://www.discogs.com/release/20283688-Elliott-Smith-Elliott-Smith","specialEdition":"Edición 25.º aniversario, remasterizada, exclusiva de tiendas independientes"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Portishead - Roseland NYC Live
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Portishead', 'Roseland NYC Live', 118000, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop'], 1998, 'Álbum en vivo de Portishead, grabado con orquesta en el Roseland Ballroom de Nueva York el 24 de julio de 1997 y editado en 1998, con "Humming", "Mysterons", "Glory Box" y "Sour Times". Edición limitada del 25.º aniversario (2024), remasterizada y ampliada a 14 temas, en doble LP de vinilo rojo con tapa gatefold, póster doble faz y pase VIP. Incluye por primera vez en vinilo "Undenied", "Numb" y "Western Eyes", y las versiones originales de "Sour Times" y "Roads". Sellado de fábrica.', ARRAY['/records/portishead-roseland-nyc-live/1.jpg', '/records/portishead-roseland-nyc-live/2.jpg', '/records/portishead-roseland-nyc-live/3.jpg'], false, '2026-12-18', 2, 2, false, false, '{"label":"Universal Music Recordings","country":"Europa","editionYear":2024,"vinylColor":"Rojo","isGatefold":true,"barcode":"602455689313","discogsUrl":"https://www.discogs.com/release/30502642-Portishead-Roseland-NYC-Live","specialEdition":"Edición limitada 25.º aniversario, remasterizada y ampliada a 14 temas, prensada en Optimal Media (Alemania)","extras":["Póster doble faz","Pase VIP de la sala"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Pavement - Terror Twilight
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pavement', 'Terror Twilight', 70000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock'], 1999, 'Quinto y último álbum de Pavement antes de su separación, de 1999, producido por Nigel Godrich, con "Spit on a Stranger", "Major Leagues" y "...And Carrot Rope". Repress de 2010 de Matador en LP, de su serie Low Price Vinyl, prensado en United Record Pressing. Sellado de fábrica.', ARRAY['/records/pavement-terror-twilight/1.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"Matador","country":"EE.UU.","editionYear":2010,"barcode":"744861026006","discogsUrl":"https://www.discogs.com/release/2193826-Pavement-Terror-Twilight","specialEdition":"Repress de la edición de 1999, serie Low Price Vinyl"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- My Bloody Valentine - m b v
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('My Bloody Valentine', 'm b v', 96000, 'Nuevo', null, 'Rock', ARRAY['Shoegaze', 'Indie Rock'], 2013, 'Tercer álbum de My Bloody Valentine, de 2013, llegado 22 años después de "Loveless", con "She Found Now", "Only Tomorrow", "Who Sees You" y "Wonder 2". Reedición de 2021 de Domino / MBV Records en LP de corte totalmente analógico, con tapa gatefold, cinco láminas de arte y código de descarga. Sellado de fábrica.', ARRAY['/records/my-bloody-valentine-m-b-v/1.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"Domino / MBV Records","country":"Europa","editionYear":2021,"isGatefold":true,"barcode":"887830016018","discogsUrl":"https://www.discogs.com/release/18803545-My-Bloody-Valentine-m-b-v","specialEdition":"Reedición, corte totalmente analógico, prensada en Optimal Media","extras":["Cinco láminas de arte (26,4 cm) en funda de PVC","Funda interior con polietileno","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Michael Jackson - Thriller (Red & Black Marble)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Michael Jackson', 'Thriller (Red & Black Marble)', 72000, 'Nuevo', null, 'Pop', ARRAY['Pop', 'Funk', 'R&B'], 1982, 'Sexto álbum de estudio de Michael Jackson, de 1982, producido por Quincy Jones, con "Wanna Be Startin'' Somethin''", "Billie Jean", "Beat It" y "Thriller". Reedición limitada de 2026 de Epic en LP, en vinilo marmolado rojo y negro. Sellado de fábrica.', ARRAY['/records/michael-jackson-thriller-red-black-marble/1.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"Epic / MJJ Productions","country":"EE.UU.","editionYear":2026,"vinylColor":"Rojo y negro marmolado","barcode":"199584611211","discogsUrl":"https://www.discogs.com/release/38876025-Michael-Jackson-Thriller","specialEdition":"Reedición limitada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Talking Heads - Stop Making Sense
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Talking Heads', 'Stop Making Sense', 90000, 'Nuevo', null, 'Rock', ARRAY['New Wave', 'Art Rock'], 1984, 'Banda sonora de la película de Jonathan Demme, grabada en el Pantages Theatre de Hollywood en diciembre de 1983, con "Psycho Killer", "Once in a Lifetime", "Burning Down the House" y "This Must Be the Place (Naive Melody)". Reedición remasterizada de 2024 de Sire / Rhino en doble LP con el show completo, prensada en GZ Media, con folleto. Sellado de fábrica.', ARRAY['/records/talking-heads-stop-making-sense/1.jpg'], false, '2026-12-18', 2, 2, false, false, '{"label":"Sire / Rhino","country":"EE.UU.","editionYear":2024,"barcode":"0603497824007","discogsUrl":"https://www.discogs.com/release/31314258-Talking-Heads-Stop-Making-Sense-Music-From-A-Film-By-Jonathan-Demme-And-Talking-Heads","specialEdition":"Reedición remasterizada, doble LP con el show completo, prensada en GZ Media","extras":["Folleto con notas de la banda"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Massive Attack v Mad Professor - Part II (Mezzanine Remix Tapes '98)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Massive Attack v Mad Professor', 'Part II (Mezzanine Remix Tapes ''98)', 87000, 'Nuevo', null, 'Electrónica', ARRAY['Dub', 'Trip Hop'], 1998, 'Versiones dub de "Mezzanine" de Massive Attack hechas por Mad Professor en 1998 y editadas en 2019, con "Angel (Angel Dust)", "Teardrop (Mazaruni Dub One)", "Inertia Creeps (Floating on Dubwise)" y "Risingson (Setting Sun Dub Two)". Edición limitada de UMC / Virgin EMI en LP de vinilo rosa transparente. Sellado de fábrica.', ARRAY['/records/massive-attack-mad-professor-part-ii/1.jpg'], false, '2026-12-18', null, 1, false, false, '{"label":"UMC / Virgin EMI","country":"Europa","editionYear":2019,"vinylColor":"Rosa transparente","barcode":"602508137853","discogsUrl":"https://www.discogs.com/release/14153302-Massive-Attack-V-Mad-Professor-Massive-Attack-V-Mad-Professor-Part-II-Mezzanine-Remix-Tapes-98","specialEdition":"Edición limitada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Verificacion: tienen que salir 11 filas.
select artist, album, price, stock from records where created_at = '2026-12-18' order by artist, album;
