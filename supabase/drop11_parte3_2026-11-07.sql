-- Larks Records -- drop 11, parte 3, 7/11/2026.
-- Fotos nuevas; precio y stock segun el Excel; fichas segun Discogs.
--   * Discos nuevos: Fela Kuti - Zombie, Joy Division - Substance, Karate - The Bed Is In The Ocean, Nick Cave & The Bad Seeds - The Boatman's Call, Nick Cave & The Bad Seeds - Let Love In, Primus - Sailing The Seas Of Cheese, Thievery Corporation - Radio Retaliation, Run-DMC - Raising Hell, Yo La Tengo - And Then Nothing Turned Itself Inside-Out.
--   * Ya existentes: Godspeed You! Black Emperor - Lift Your Skinny Fists Like Antennas To Heaven (fotos, precio y stock).
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/godspeed-lift-your-skinny-fists/1.jpg', '/records/godspeed-lift-your-skinny-fists/2.jpg', '/records/godspeed-lift-your-skinny-fists/3.jpg'], price = 80000, stock = 2 where artist = 'Godspeed You! Black Emperor' and album = 'Lift Your Skinny Fists Like Antennas To Heaven';

-- Fela Kuti - Zombie
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Fela Kuti', 'Zombie', 80000, 'Nuevo', null, 'Funk', ARRAY['Afrobeat', 'World'], 1976, 'Álbum de Fela Kuti y Africa 70 de 1976, con dos largos temas: "Zombie", sátira feroz contra los soldados del régimen militar nigeriano, y "Mr Follow Follow". Uno de los discos más políticos y célebres del afrobeat. Reedición de 2022 de Knitting Factory Records. Sellado de fábrica.', ARRAY['/records/fela-kuti-zombie/1.jpg', '/records/fela-kuti-zombie/2.jpg', '/records/fela-kuti-zombie/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Knitting Factory Records","country":"Europa","barcode":"720841206118","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/23354300-Fela-And-Afrika-70-Zombie","specialEdition":"Reedición"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Joy Division - Substance
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Joy Division', 'Substance', 105000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'New Wave'], 1988, 'Recopilación de Joy Division de 1988 con sus singles y lados B, entre ellos "Transmission", "She''s Lost Control" y "Love Will Tear Us Apart" (versión Pennine). Reedición de 2015 de Factory en doble LP de 180 gramos, cortada desde los remasters de 2010, con réplica de la funda original y dos fundas interiores impresas. Prensada en Alemania. Sellado de fábrica.', ARRAY['/records/joy-division-substance/1.jpg', '/records/joy-division-substance/2.jpg', '/records/joy-division-substance/3.jpg', '/records/joy-division-substance/4.jpg'], false, '2026-11-07', 2, 1, false, false, '{"label":"Factory","country":"Alemania","barcode":"825646183937","editionYear":2015,"discogsUrl":"https://www.discogs.com/release/7132351-Joy-Division-Substance","specialEdition":"Reedición remasterizada, 180 gramos","extras":["Dos fundas interiores impresas","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Karate - The Bed Is In The Ocean
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Karate', 'The Bed Is In The Ocean', 87000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Slowcore'], 1998, 'Álbum de Karate de 1998, con "There Are Ghosts", "The Same Stars" y "Diazapam": guitarras limpias y delicadas, jazz y slowcore del trío de Boston. Reedición remasterizada de 2022 de Numero Group en vinilo Lego Tri-color (amarillo, blanco y verde), con funda interior impresa. Sellado de fábrica.', ARRAY['/records/karate-the-bed-is-in-the-ocean/1.jpg', '/records/karate-the-bed-is-in-the-ocean/2.jpg', '/records/karate-the-bed-is-in-the-ocean/3.jpg', '/records/karate-the-bed-is-in-the-ocean/4.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Numero Group","country":"US","barcode":"825764190527","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/21874573-Karate-The-Bed-Is-In-The-Ocean","vinylColor":"Lego Tri-color (amarillo / blanco / verde)","specialEdition":"Reedición remasterizada, edición limitada, prensada en Canadá","extras":["Funda interior impresa"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Nick Cave & The Bad Seeds - The Boatman's Call
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nick Cave & The Bad Seeds', 'The Boatman''s Call', 80000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock'], 1997, 'Álbum de Nick Cave & The Bad Seeds de 1997, el más íntimo de su discografía, con "Into My Arms", "People Ain''t No Good" y "(Are You) The One That I''ve Been Waiting For?". Reedición de 2016 de Mute en vinilo de 180 gramos, con funda interior impresa a color con las letras. Sellado de fábrica.', ARRAY['/records/nick-cave-the-boatmans-call/1.jpg', '/records/nick-cave-the-boatmans-call/2.jpg', '/records/nick-cave-the-boatmans-call/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Mute","country":"Europa","barcode":"5414939711015","editionYear":2016,"discogsUrl":"https://www.discogs.com/release/22338679-Nick-Cave-The-Bad-Seeds-The-Boatmans-Call","specialEdition":"Reedición, 180 gramos","extras":["Funda interior impresa a color con letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Nick Cave & The Bad Seeds - Let Love In
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nick Cave & The Bad Seeds', 'Let Love In', 80000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Post-Punk'], 1994, 'Álbum de Nick Cave & The Bad Seeds de 1994, con "Do You Love Me?", "Loverman" y "Red Right Hand", uno de los discos centrales de su obra. Reedición remasterizada de 2015 de Mute / BMG en vinilo de 180 gramos, con funda interior impresa y código de descarga. Sellado de fábrica.', ARRAY['/records/nick-cave-let-love-in/1.jpg', '/records/nick-cave-let-love-in/2.jpg', '/records/nick-cave-let-love-in/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Mute / BMG","country":"Europa","barcode":"5414939710810","editionYear":2015,"discogsUrl":"https://www.discogs.com/release/6656220-Nick-Cave-And-The-Bad-Seeds-Let-Love-In","specialEdition":"Reedición remasterizada, 180 gramos","extras":["Funda interior impresa","Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Primus - Sailing The Seas Of Cheese
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Primus', 'Sailing The Seas Of Cheese', 78000, 'Nuevo', null, 'Rock', ARRAY['Funk Rock', 'Alternative Metal'], 1991, 'Álbum de Primus de 1991, con "Jerry Was a Race Car Driver" y "Tommy the Cat", el funk metal retorcido de Les Claypool en su forma más icónica. Reedición de 2022 de Interscope / UMe en vinilo de 180 gramos, con nuevo mix estéreo supervisado por Claypool y hoja de letras. Prensada en Polonia. Sellado de fábrica.', ARRAY['/records/primus-sailing-the-seas-of-cheese/1.jpg', '/records/primus-sailing-the-seas-of-cheese/2.jpg', '/records/primus-sailing-the-seas-of-cheese/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Interscope Records / UMe","country":"Europa","barcode":"602537331260","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/34348153-Primus-Sailing-The-Seas-Of-Cheese","vinylColor":"Negro","specialEdition":"Reedición, 180 gramos, nuevo mix estéreo","extras":["Hoja de letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Thievery Corporation - Radio Retaliation
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Thievery Corporation', 'Radio Retaliation', 85000, 'Nuevo', null, 'Electrónica', ARRAY['Downtempo', 'Dub'], 2008, 'Álbum de Thievery Corporation de 2008, un disco de dub, downtempo y música del mundo con un fuerte tono político, con "Sound the Alarm", "Hare Krisna" y "El Pueblo Unido". Reedición de 2026 de Primary Wave Music en doble LP. Sellado de fábrica.', ARRAY['/records/thievery-corporation-radio-retaliation/1.jpg', '/records/thievery-corporation-radio-retaliation/2.jpg', '/records/thievery-corporation-radio-retaliation/3.jpg', '/records/thievery-corporation-radio-retaliation/4.jpg'], false, '2026-11-07', 2, 1, false, false, '{"label":"Primary Wave Music","country":"Europa","barcode":"792755881163","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38025720-Thievery-Corporation-Radio-Retaliation","specialEdition":"Reedición"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Run-DMC - Raising Hell
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Run-DMC', 'Raising Hell', 80000, 'Nuevo', null, 'Hip-Hop', ARRAY['Hip Hop'], 1986, 'Álbum de Run-DMC de 1986, con "Peter Piper", "It''s Tricky", "My Adidas" y "Walk This Way" junto a Aerosmith, el disco que llevó al hip hop al mainstream. Repress de 2017 de Arista / Legacy en vinilo de 180 gramos, con código de descarga. Sellado de fábrica.', ARRAY['/records/run-dmc-raising-hell/1.jpg', '/records/run-dmc-raising-hell/2.jpg', '/records/run-dmc-raising-hell/3.jpg'], false, '2026-11-07', null, 2, false, false, '{"label":"Arista / Legacy","country":"Europa","barcode":"889854381417","editionYear":2017,"discogsUrl":"https://www.discogs.com/release/10908840-Run-DMC-Raising-Hell","specialEdition":"Repress, 180 gramos","extras":["Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Yo La Tengo - And Then Nothing Turned Itself Inside-Out
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Yo La Tengo', 'And Then Nothing Turned Itself Inside-Out', 88000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Dream Pop'], 2000, 'Álbum de Yo La Tengo de 2000, un disco sereno y nocturno con "Everyday", "Our Way to Fall" y "Saturday". Reedición de 2018 de Matador en doble LP con funda gatefold, igual que la original, y cupón de descarga digital. Sellado de fábrica.', ARRAY['/records/yo-la-tengo-and-then-nothing/1.jpg', '/records/yo-la-tengo-and-then-nothing/2.jpg', '/records/yo-la-tengo-and-then-nothing/3.jpg'], false, '2026-11-07', 2, 0, false, false, '{"label":"Matador","country":"US","barcode":"744861037101","editionYear":2018,"discogsUrl":"https://www.discogs.com/release/12881920-Yo-La-Tengo-And-Then-Nothing-Turned-Itself-Inside-Out","isGatefold":true,"specialEdition":"Reedición","extras":["Cupón de descarga digital"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
