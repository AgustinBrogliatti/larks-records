-- Larks Records -- Drop de diciembre 3 (fecha 12/12/2026): 7 discos nuevos + Boris Pink (llega la pre-venta) + 3 reingresos.
-- Nuevos: Aphex Twin - Selected Ambient Works Volume II, Boards of Canada - Hi Scores, Joy Division - Love Will Tear Us Apart,
-- Mogwai - Young Team (agotado: ya vendido), Pylon - Chomp, Stevie Wonder - Songs in the Key of Life, Talking Heads - Speaking in Tongues.
-- Stock = disponible del Excel (descontando ventas y reservas). Se puede correr completo y repetir sin problema (upsert por artista + album).

-- Aphex Twin - Selected Ambient Works Volume II
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Aphex Twin', 'Selected Ambient Works Volume II', 160000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient', 'Experimental'], 1994, 'Segundo álbum de Aphex Twin, de 1994, un disco de ambient oscuro y minimalista, con las piezas sin título numeradas y cierres como "Blue Calx". Edición expandida de 2024 de Warp Records en cuádruple LP, remasterizada por Matt Colton, prensada en BioVinyl, con tapa de lomo ancho estampado en foil y un folleto con notas y hoja de stickers. Sellado de fábrica.', ARRAY['/records/aphex-twin-saw-ii/1.jpg', '/records/aphex-twin-saw-ii/2.jpg', '/records/aphex-twin-saw-ii/3.jpg'], false, '2026-12-12', 4, 1, false, false, '{"label":"Warp Records","country":"Mundial","barcode":"5056614797794","editionYear":2024,"discogsUrl":"https://www.discogs.com/release/31768115-Aphex-Twin-Selected-Ambient-Works-Volume-II","specialEdition":"Edición expandida, remasterizado, 4 LP, BioVinyl","extras":["Folleto desplegable con notas","Hoja de stickers"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Boards of Canada - Hi Scores
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Boards of Canada', 'Hi Scores', 85000, 'Nuevo', null, 'Electrónica', ARRAY['Downtempo', 'Ambient'], 1996, 'Primer EP de Boards of Canada, de 1996, con "Turquoise Hexagon Sun", "Nlogax", "June 9th" y "Everything You Do Is a Balloon". Reedición de 2026 de Warp Records en 12" de 33 ⅓ RPM, con tapa gatefold de relieve seco, cuatro insertos impresos de una cara y surcos finales grabados. Sellado de fábrica.', ARRAY['/records/boards-of-canada-hi-scores/1.jpg', '/records/boards-of-canada-hi-scores/2.jpg', '/records/boards-of-canada-hi-scores/3.jpg', '/records/boards-of-canada-hi-scores/4.jpg'], false, '2026-12-12', null, 1, false, false, '{"label":"Warp Records","country":"Reino Unido","barcode":"5056818809651","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/39059828-Boards-Of-Canada-Hi-Scores","specialEdition":"Reedición, EP, 12\" 33 ⅓ RPM, tapa gatefold","extras":["4 insertos impresos de una cara"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Joy Division - Love Will Tear Us Apart
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Joy Division', 'Love Will Tear Us Apart', 67000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'New Wave'], 1980, 'Single de Joy Division, de 1980, producido por Martin Hannett, con "Love Will Tear Us Apart" en el lado A y "These Days" en el lado B. Reedición de 2020 de Factory en 12" de 45 RPM y 180 gramos, remasterizada. Sellado de fábrica.', ARRAY['/records/joy-division-love-will-tear-us-apart/1.jpg', '/records/joy-division-love-will-tear-us-apart/2.jpg', '/records/joy-division-love-will-tear-us-apart/3.jpg'], false, '2026-12-12', null, 2, false, false, '{"label":"Factory","country":"Europa","barcode":"190295269449","editionYear":2020,"discogsUrl":"https://www.discogs.com/release/15622231-Joy-Division-Love-Will-Tear-Us-Apart","specialEdition":"Reedición, remasterizado, 12\" 45 RPM, 180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Mogwai - Young Team
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Mogwai', 'Young Team', 95000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 1997, 'Álbum debut de Mogwai, de 1997, uno de los discos fundacionales del post-rock, con "Yes! I Am a Long Way from Home", "Like Herod", "R U Still in 2 It" y "Mogwai Fear Satan", con la voz de Aidan Moffat. Edición especial remasterizada de 2026 de Chemikal Underground en doble LP de vinilo rojo. Sellado de fábrica.', ARRAY['/records/mogwai-young-team/1.jpg', '/records/mogwai-young-team/2.jpg', '/records/mogwai-young-team/3.jpg'], false, '2026-12-12', 2, 0, false, false, '{"label":"Chemikal Underground","country":"Mundial","barcode":"5063176128911","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38887779-Mogwai-Young-Team","vinylColor":"Rojo","specialEdition":"Edición especial, remasterizado, doble LP"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Pylon - Chomp
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pylon', 'Chomp', 75000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'New Wave', 'Experimental'], 1983, 'Segundo álbum de Pylon, de 1983, de la escena new wave de Athens, Georgia, con "K", "Crazy", "Beep", "M-Train" y "Gyrate". Reedición remasterizada de 2025 de New West Records en LP de vinilo multicolor salpicado, edición limitada, con tapa troquelada de borde irregular. Sellado de fábrica.', ARRAY['/records/pylon-chomp/1.jpg', '/records/pylon-chomp/2.jpg', '/records/pylon-chomp/3.jpg', '/records/pylon-chomp/4.jpg'], false, '2026-12-12', null, 2, false, false, '{"label":"New West Records","country":"EE.UU.","barcode":"607396598212","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35911663-Pylon-4-Chomp","vinylColor":"Multicolor salpicado (splatter)","specialEdition":"Reedición, remasterizado, edición limitada, tapa troquelada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Stevie Wonder - Songs in the Key of Life
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Stevie Wonder', 'Songs in the Key of Life', 110000, 'Nuevo', null, 'Soul', ARRAY['Soul', 'Disco'], 1976, 'Álbum doble de Stevie Wonder, de 1976, con "Sir Duke", "I Wish", "Isn''t She Lovely" y "As". Reedición de 2017 de Tamla / Motown de la serie Back to Black, en doble LP de 180 gramos más un EP de 7", con tapa gatefold y libreto de 24 páginas con las letras. Sellado de fábrica.', ARRAY['/records/stevie-wonder-songs-in-the-key-of-life/1.jpg', '/records/stevie-wonder-songs-in-the-key-of-life/2.jpg', '/records/stevie-wonder-songs-in-the-key-of-life/3.jpg'], false, '2026-12-12', 3, 1, false, false, '{"label":"Tamla / Motown","country":"Europa","barcode":"600753164228","editionYear":2017,"discogsUrl":"https://www.discogs.com/release/10892412-Stevie-Wonder-Songs-In-The-Key-Of-Life","specialEdition":"Reedición, serie Back to Black, 2 LP 180 gramos + EP 7\"","extras":["EP de 7\"","Libreto de 24 páginas con letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Talking Heads - Speaking in Tongues
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Talking Heads', 'Speaking in Tongues', 76000, 'Nuevo', null, 'Rock', ARRAY['New Wave', 'Art Rock'], 1983, 'Quinto álbum de Talking Heads, de 1983, con "Burning Down the House", "This Must Be the Place (Naive Melody)", "Girlfriend Is Better" y "Slippery People". Reedición de 2013 de Rhino Vinyl / Sire en LP de 180 gramos, con lacas cortadas de las cintas analógicas originales por Bernie Grundman, réplica de la tapa original y funda interior personalizada. Sellado de fábrica.', ARRAY['/records/talking-heads-speaking-in-tongues/1.jpg', '/records/talking-heads-speaking-in-tongues/2.jpg', '/records/talking-heads-speaking-in-tongues/3.jpg', '/records/talking-heads-speaking-in-tongues/4.jpg'], false, '2026-12-12', null, 1, false, false, '{"label":"Rhino Vinyl / Sire","country":"EE.UU.","barcode":"081227966652","editionYear":2013,"discogsUrl":"https://www.discogs.com/release/4620453-Talking-Heads-Speaking-In-Tongues","specialEdition":"Reedición, 180 gramos, réplica de la tapa original","extras":["Funda interior personalizada"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Boris - Pink: llego la pre-venta. Precio nuevo, fotos nuevas, sale de pre-venta y stock real.
update records set price = 96000, stock = 2, pre_order = false, images = ARRAY['/records/boris-pink/1.jpg', '/records/boris-pink/2.jpg', '/records/boris-pink/3.jpg', '/records/boris-pink/4.jpg', '/records/boris-pink/5.jpg']
where artist = 'Boris' and album = 'Pink';

-- Reingresos (suman al stock disponible; precios sin cambios).
update records set stock = 3 where artist = 'Talking Heads' and album = 'Talking Heads: 77';
update records set stock = 3 where artist = 'The Gun Club' and album = 'Fire of Love';
update records set stock = 2, images = ARRAY['/records/aphex-twin-saw-85-92/1.jpg', '/records/aphex-twin-saw-85-92/2.jpg', '/records/aphex-twin-saw-85-92/3.jpg']
where artist = 'Aphex Twin' and album = 'Selected Ambient Works 85-92';

-- Verificacion: tienen que salir 7 filas nuevas + Pink + 3 reingresos (11 filas).
select artist, album, price, stock, pre_order from records
where created_at = '2026-12-12' or (artist, album) in (('Boris','Pink'),('Talking Heads','Talking Heads: 77'),('The Gun Club','Fire of Love'),('Aphex Twin','Selected Ambient Works 85-92'))
order by artist, album;
