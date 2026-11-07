-- Larks Records -- drop 11, parte 2 (B: exclusivos, para despues de la feria), 5/11/2026.
-- Fotos nuevas; precio y stock segun el Excel; fichas segun Discogs.
--   * Discos nuevos: MGMT - Oracular Spectacular, A Tribe Called Quest - The Low End Theory, The Jesus and Mary Chain - Psychocandy, Depeche Mode - Violator, Duster - Stratosphere, Talking Heads - Talking Heads: 77, The Clash - London Calling.
--   * Ya existentes: Bauhaus - In The Flat Field, Gorillaz - Gorillaz (fotos, precio, stock y ficha; los que estaban "a pedido" pasan a stock).
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/bauhaus-in-the-flat-field/1.jpg', '/records/bauhaus-in-the-flat-field/2.jpg', '/records/bauhaus-in-the-flat-field/3.jpg'], created_at = '2026-11-07', price = 80000, stock = 1 where artist = 'Bauhaus' and album = 'In The Flat Field';
update records set images = ARRAY['/records/gorillaz-gorillaz/1.jpg', '/records/gorillaz-gorillaz/2.jpg', '/records/gorillaz-gorillaz/3.jpg'], created_at = '2026-11-07', price = 90000, stock = 1, pre_order = false, description = 'Álbum debut de Gorillaz, el proyecto animado de Damon Albarn y Jamie Hewlett, que mezcla hip hop, dub y pop electrónico con invitados como Del The Funky Homosapien e Ibrahim Ferrer. Repress de 2026 de Parlophone en doble LP con funda gatefold y un nuevo corte de lacquer. Sellado de fábrica.', edition_details = '{"editionYear":2026,"label":"Parlophone","discogsUrl":"https://www.discogs.com/release/37747407-Gorillaz-Gorillaz","country":"Reino Unido y Europa","barcode":"724353113810","isGatefold":true,"specialEdition":"Repress con nuevo corte de lacquer"}' where artist = 'Gorillaz' and album = 'Gorillaz';

-- MGMT - Oracular Spectacular
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('MGMT', 'Oracular Spectacular', 74000, 'Nuevo', null, 'Rock', ARRAY['Indie Pop', 'Psychedelic Rock'], 2007, 'Álbum debut de MGMT, de 2007, con "Time to Pretend", "Electric Feel" y "Kids", el disco que volvió himnos al synth-pop psicodélico del dúo de Brooklyn. Reedición de 2023 de Columbia, con funda interior impresa con foto de la banda y letras. Sellado de fábrica.', ARRAY['/records/mgmt-oracular-spectacular/1.jpg', '/records/mgmt-oracular-spectacular/2.jpg', '/records/mgmt-oracular-spectacular/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Columbia","country":"US","barcode":"888430453210","editionYear":2023,"discogsUrl":"https://www.discogs.com/release/31093997-MGMT-Oracular-Spectacular","specialEdition":"Reedición","extras":["Funda interior impresa con foto de la banda y letras"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- A Tribe Called Quest - The Low End Theory
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('A Tribe Called Quest', 'The Low End Theory', 90000, 'Nuevo', null, 'Hip-Hop', ARRAY['Jazz Rap', 'Conscious'], 1991, 'Segundo álbum de A Tribe Called Quest, de 1991, con "Check the Rhime", "Scenario" y "Jazz (We''ve Got)", la fusión de jazz y hip hop que marcó al género. Reedición remasterizada de 2023 de Jive, en doble LP prensado por GZ Media. Sellado de fábrica.', ARRAY['/records/a-tribe-called-quest-the-low-end-theory/1.jpg', '/records/a-tribe-called-quest-the-low-end-theory/2.jpg', '/records/a-tribe-called-quest-the-low-end-theory/3.jpg'], false, '2026-11-07', 2, 1, false, false, '{"label":"Jive","country":"Europa","barcode":"012414141811","editionYear":2023,"discogsUrl":"https://www.discogs.com/release/26241551-A-Tribe-Called-Quest-The-Low-End-Theory","specialEdition":"Reedición remasterizada, doble LP prensado por GZ Media (República Checa)"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Jesus and Mary Chain - Psychocandy
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Jesus and Mary Chain', 'Psychocandy', 78000, 'Nuevo', null, 'Rock', ARRAY['Noise Pop', 'Shoegaze'], 1985, 'Álbum debut de The Jesus and Mary Chain, de 1985, con "Just Like Honey" y "The Living End", la mezcla de melodías pop de los 60 con paredes de feedback que anticipó al shoegaze. Edición del 40 aniversario (2025) de Third Man Records, remasterizada: cortada en Detroit por Warren Defever desde transfers de alta definición (192 kHz) del mix original. Sellado de fábrica.', ARRAY['/records/the-jesus-and-mary-chain-psychocandy/1.jpg', '/records/the-jesus-and-mary-chain-psychocandy/2.jpg', '/records/the-jesus-and-mary-chain-psychocandy/3.jpg', '/records/the-jesus-and-mary-chain-psychocandy/4.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Third Man Records","country":"US","barcode":"810074425216","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35673769-The-Jesus-And-Mary-Chain-Psychocandy","vinylColor":"Negro","specialEdition":"40 aniversario, remasterizada, cortada en Third Man Mastering (Detroit) desde transfers de 192 kHz del mix original de 1985"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Depeche Mode - Violator
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Depeche Mode', 'Violator', 82000, 'Nuevo', null, 'Electrónica', ARRAY['Synth-pop', 'New Wave'], 1990, 'Séptimo álbum de Depeche Mode, de 1990, con "Personal Jesus", "Enjoy the Silence" y "Policy of Truth", el disco que los llevó a los estadios. Reedición remasterizada de 2025 de Mute / Columbia, con funda gatefold. Sellado de fábrica.', ARRAY['/records/depeche-mode-violator/1.jpg', '/records/depeche-mode-violator/2.jpg', '/records/depeche-mode-violator/3.jpg', '/records/depeche-mode-violator/4.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Mute / Columbia","country":"US","barcode":"198028410816","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/33601236-Depeche-Mode-Violator","isGatefold":true,"specialEdition":"Reedición remasterizada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Duster - Stratosphere
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Duster', 'Stratosphere', 80000, 'Nuevo', null, 'Rock', ARRAY['Slowcore', 'Indie Rock'], 1998, 'Álbum debut de Duster, de 1998, cuatro canciones de guitarras brumosas y arpegiadas que cerraron y reinventaron la primera ola del slowcore. Edición del 25 aniversario de Numero Group: numerada, en vinilo Constellations Splatter de 180 gramos, con hoja de letras y póster. Sellado de fábrica.', ARRAY['/records/duster-stratosphere/1.jpg', '/records/duster-stratosphere/2.jpg', '/records/duster-stratosphere/3.jpg', '/records/duster-stratosphere/4.jpg'], false, '2026-11-07', null, 0, false, false, '{"label":"Numero Group","country":"US","barcode":"825764192538","editionYear":2023,"discogsUrl":"https://www.discogs.com/release/27866160-Duster-2-Stratosphere","vinylColor":"Constellations Splatter (transparente con salpicado amarillo y verde)","specialEdition":"25 aniversario, edición limitada numerada, 180 gramos","extras":["Hoja de letras","Póster"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Talking Heads - Talking Heads: 77
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Talking Heads', 'Talking Heads: 77', 66500, 'Nuevo', null, 'Rock', ARRAY['New Wave', 'Art Rock'], 1977, 'Álbum debut de Talking Heads, de 1977, con "Psycho Killer" y "Uh-Oh, Love Comes to Town", el nacimiento del art rock nervioso y minimalista de la escena de Nueva York. Reedición de 2020 de Sire, prensada en la Unión Europea, con funda interior impresa con letras, créditos y foto de la banda. Sellado de fábrica.', ARRAY['/records/talking-heads-77/1.jpg', '/records/talking-heads-77/2.jpg', '/records/talking-heads-77/3.jpg'], false, '2026-11-07', null, 1, false, false, '{"label":"Sire","country":"Europa","barcode":"081227988418","editionYear":2020,"discogsUrl":"https://www.discogs.com/release/16445172-Talking-Heads-Talking-Heads-77","specialEdition":"Reedición","extras":["Funda interior impresa con letras, créditos y foto de la banda"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Clash - London Calling
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Clash', 'London Calling', 85000, 'Nuevo', null, 'Rock', ARRAY['Punk', 'Post-Punk'], 1979, 'Tercer álbum de The Clash, de 1979, doble LP con "London Calling", "Train in Vain" y "Rudie Can''t Fail", donde el punk se abre al reggae, el ska y el rockabilly. Reedición remasterizada de 2013 de Epic, en vinilo de 180 gramos. Sellado de fábrica.', ARRAY['/records/the-clash-london-calling/1.jpg', '/records/the-clash-london-calling/2.jpg', '/records/the-clash-london-calling/3.jpg'], false, '2026-11-07', 2, 1, false, false, '{"label":"Epic","country":"Europa","barcode":"887254469919","editionYear":2013,"discogsUrl":"https://www.discogs.com/release/27888543-The-Clash-London-Calling","specialEdition":"Reedición remasterizada, 180 gramos"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
