-- Larks Records -- PENDIENTE, NO CORRER TODAVIA: discos comprados que aun no llegaron (6).
-- Correr cuando lleguen: quedan publicados como stock normal (sin etiqueta de proximo ingreso) y con fecha de hoy.
-- Antes de correr, revisar el stock de cada uno (abajo esta cargado lo comprado) y borrar los que no hayan llegado.
-- Es upsert por artista + album: se puede repetir sin problema.

-- Frank Zappa - Joe's Garage Acts I, II & III
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Frank Zappa', 'Joe''s Garage Acts I, II & III', 110000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock', 'Jazz-Rock', 'Art Rock'], 1979, 'Ópera rock de Frank Zappa, de 1979, publicada originalmente como dos discos (Act I y Acts II & III), con "Joe''s Garage", "Catholic Girls", "Packard Goose" y "Watermelon in Easter Hay". Edición remasterizada de 2016 de Zappa Records en triple LP de 180 gramos.', ARRAY['/records/frank-zappa-joes-garage/1.jpg'], false, current_date, 3, 1, false, false, '{"label":"Zappa Records","country":"EE.UU.","editionYear":2016,"barcode":"824302386118","discogsUrl":"https://www.discogs.com/release/9484648-Zappa-Joes-Garage-Acts-1-2-3","specialEdition":"Remasterizado en 2016, triple LP de 180 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Minutemen - What Makes a Man Start Fires?
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Minutemen', 'What Makes a Man Start Fires?', 80000, 'Nuevo', null, 'Rock', ARRAY['Punk'], 1983, 'Álbum de Minutemen, de 1983, cuyas bases se grabaron en la madrugada del 3 de julio de 1982 en Music Lab, en Hollywood, y que mezcló Spot. Reedición de SST Records en LP, con prensado Rainbo.', ARRAY['/records/minutemen-what-makes-a-man-start-fires/1.jpg'], false, current_date, null, 1, false, false, '{"label":"SST Records","country":"EE.UU.","barcode":"018861001418","discogsUrl":"https://www.discogs.com/release/3277148-Minutemen-What-Makes-A-Man-Start-Fires","specialEdition":"Reedición, prensado Rainbo"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Geese - 3D Country
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Geese', '3D Country', 76000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Country Rock', 'Alternative Rock'], 2023, 'Segundo álbum de Geese, de 2023, con "2122", "Domino" y "Cowboy Nudist". Edición limitada de Partisan / Play It Again Sam en LP de vinilo transparente (Crystal Clear), con obi y sticker.', ARRAY['/records/geese-3d-country/1.jpg'], false, current_date, null, 1, false, false, '{"label":"Partisan Records / Play It Again Sam","country":"EE.UU. y Europa","editionYear":2023,"vinylColor":"Transparente (Crystal Clear)","barcode":"5400863093112","discogsUrl":"https://www.discogs.com/release/27518394-Geese-3D-Country","specialEdition":"Edición limitada","extras":["Obi","Sticker promocional"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Sleep - Dopesmoker
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sleep', 'Dopesmoker', 85000, 'Nuevo', null, 'Rock', ARRAY['Stoner Rock', 'Doom Metal'], 2003, 'Álbum de Sleep con un único tema de más de una hora, "Dopesmoker" (1:03:29), grabado a mediados de los noventa y editado en 2003. Reedición remasterizada de 2022 de Third Man Records en doble LP, con "Hot Lava Man", tapa gatefold tip-on, fundas interiores impresas y póster.', ARRAY['/records/sleep-dopesmoker/1.jpg'], false, current_date, 2, 1, false, false, '{"label":"Third Man Records","country":"EE.UU.","editionYear":2022,"isGatefold":true,"barcode":"810074422215","discogsUrl":"https://www.discogs.com/release/25416709-Sleep-Dopesmoker","specialEdition":"Reedición remasterizada, doble LP con tapa gatefold tip-on","extras":["Fundas interiores impresas","Póster"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Sade - The Best of Sade
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sade', 'The Best of Sade', 96000, 'Nuevo', null, 'Soul', ARRAY['Smooth Jazz', 'Soul'], 1994, 'Recopilatorio de Sade, de 1994, con "Smooth Operator", "Your Love Is King", "The Sweetest Taboo" y "No Ordinary Love". Reedición de 2016 de Sony Music / Epic, de la serie Legacy Vinyl, en doble LP de 180 gramos con tapa gatefold.', ARRAY['/records/sade-the-best-of-sade/1.jpg'], false, current_date, 2, 1, false, false, '{"label":"Sony Music / Epic","country":"Europa","editionYear":2016,"isGatefold":true,"barcode":"888751805910","discogsUrl":"https://www.discogs.com/release/8131475-Sade-The-Best-Of-Sade","specialEdition":"Serie Legacy Vinyl, doble LP de 180 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Pavement - Slanted and Enchanted
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pavement', 'Slanted and Enchanted', 75000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Lo-Fi'], 1992, 'Álbum debut de Pavement, de 1992, con "Summer Babe (Winter Version)", "Trigger Cut", "Here" y "Zurich Is Stained". Repress de 2010 de Matador en LP de 120 gramos.', ARRAY['/records/pavement-slanted-and-enchanted/1.jpg'], false, current_date, null, 2, false, false, '{"label":"Matador","country":"EE.UU.","editionYear":2010,"barcode":"744861003809","discogsUrl":"https://www.discogs.com/release/2299966-Pavement-Slanted-And-Enchanted","specialEdition":"Repress de 2010, 120 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Verificacion: tienen que salir tantas filas como discos hayas dejado.
select artist, album, price, stock from records where created_at = current_date order by artist, album;
