-- Larks Records -- Moby 18 y Fishmans Long Season (CD), fecha 12/12/2026. Fotos de Pylon - Chomp (3 y 4) reemplazadas: no requiere SQL.
-- Stock = disponible del Excel. Se puede correr completo y repetir sin problema (upsert por artista + album).

-- Moby - 18
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Moby', '18', 95000, 'Nuevo', null, 'Electrónica', ARRAY['Downtempo', 'Ambient', 'Electrónica'], 2002, 'Álbum de Moby, de 2002, sucesor de "Play", con "We Are All Made of Stars", "In This World", "Extreme Ways" y "Sunday (The Day Before My Birthday)". Reedición de 2022 de Little Idiot en doble LP de 140 gramos con tapa gatefold, prensada en Optimal Media (Alemania). Sellado de fábrica.', ARRAY['/records/moby-18/1.jpg', '/records/moby-18/2.jpg', '/records/moby-18/3.jpg'], false, '2026-12-12', 2, 2, false, false, '{"label":"Little Idiot","country":"Mundial","barcode":"5060236631541","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/24472658-Moby-18","specialEdition":"Reedición, 140 gramos, tapa gatefold, prensada en Optimal Media (Alemania)"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Fishmans - Long Season (CD)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Fishmans', 'Long Season (CD)', 65000, 'Nuevo', null, 'Rock', ARRAY['Dub', 'Dream Pop', 'Experimental'], 1996, 'Álbum de Fishmans, de 1996, una única pieza continua de 35 minutos y uno de los discos más queridos de la banda, entre el dub, el dream pop y la experimentación. Edición en CD remasterizado (SHM-CD) de 2016, con obi, de la serie Fishmans 25 - Silver Anniversary. Sellado.', ARRAY['/records/fishmans-long-season/1.jpg', '/records/fishmans-long-season/2.jpg', '/records/fishmans-long-season/3.jpg'], false, '2026-12-12', null, 1, false, false, '{"label":"Universal Music (Polydor)","country":"Japón","barcode":"4988031173527","editionYear":2016,"discogsUrl":"https://www.discogs.com/release/9071180-Fishmans-Long-Season","specialEdition":"CD remasterizado SHM-CD, serie Fishmans 25 - Silver Anniversary","extras":["Obi"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Verificacion: tienen que salir 2 filas.
select artist, album, price, stock from records
where (artist, album) in (('Moby','18'),('Fishmans','Long Season (CD)'))
order by artist, album;
