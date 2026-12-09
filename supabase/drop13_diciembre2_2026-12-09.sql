-- Larks Records -- Drop de diciembre 2 (fecha 9/12/2026): Aphex Twin - Classics, Autechre - Quaristice, Beach House - Depression Cherry,
-- David Bowie - Blackstar (agotado: 3 ventas cargadas en el Excel), Burial - Antidawn, Talk Talk - The Colour of Spring.
-- Tambien actualiza las fotos de The Gun Club - Miami (set nuevo, 4 fotos). Precio y stock segun el Excel; fichas segun Discogs.
-- Se puede correr completo y repetir sin problema (upsert por artista + album).

-- Aphex Twin - Classics
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Aphex Twin', 'Classics', 99000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Techno', 'Experimental'], 1995, 'Compilado de Aphex Twin, de 1995, que reúne sus primeros singles para R&S, con "Digeridoo", "Flaphead", "Polynomial-C" y "Analogue Bubblebath". Reedición remasterizada de 2025 de R&S Records en doble LP, con hoja de stickers con las portadas de los singles "Digeridoo" y "Xylem Tube". Sellado de fábrica.', ARRAY['/records/aphex-twin-classics/1.jpg', '/records/aphex-twin-classics/2.jpg', '/records/aphex-twin-classics/3.jpg', '/records/aphex-twin-classics/4.jpg', '/records/aphex-twin-classics/5.jpg'], false, '2026-12-09', 2, 1, false, false, '{"label":"R&S Records","country":"Bélgica","barcode":"5055274710976","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35303365-The-Aphex-Twin-Classics","specialEdition":"Reedición, remasterizado, doble LP","extras":["Hoja de stickers con las portadas de los singles Digeridoo y Xylem Tube"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Autechre - Quaristice
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Autechre', 'Quaristice', 104000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Experimental', 'Ambient'], 2008, 'Álbum de Autechre, de 2008, formado por 20 piezas cortas entre el glitch, el IDM y el ambient, con "Altibzz", "Plyphon", "Rale" y "Steels". Reedición de 2025 de Warp Records en doble LP, con diseño de The Designers Republic. Sellado de fábrica.', ARRAY['/records/autechre-quaristice/1.jpg', '/records/autechre-quaristice/2.jpg', '/records/autechre-quaristice/3.jpg'], false, '2026-12-09', 2, 1, false, false, '{"label":"Warp Records","country":"Europa","barcode":"5056818803093","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/35012846-Autechre-Quaristice","specialEdition":"Reedición, doble LP"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Beach House - Depression Cherry
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Beach House', 'Depression Cherry', 70000, 'Nuevo', null, 'Rock', ARRAY['Dream Pop', 'Indie Pop', 'Indie Rock'], 2015, 'Álbum de Beach House, de 2015, de dream pop, con "Levitation", "Sparks", "Space Song" y "Wildflower". Reedición de 2024 de Sub Pop en LP negro, con tapa de papel metalizado (metallic foil jacket). Sellado de fábrica.', ARRAY['/records/beach-house-depression-cherry/1.jpg', '/records/beach-house-depression-cherry/2.jpg', '/records/beach-house-depression-cherry/3.jpg', '/records/beach-house-depression-cherry/4.jpg'], false, '2026-12-09', null, 3, false, false, '{"label":"Sub Pop","country":"EE.UU.","barcode":"098787112214","editionYear":2024,"discogsUrl":"https://www.discogs.com/release/34229752-Beach-House-Depression-Cherry","specialEdition":"Reedición, vinilo negro, tapa metalizada"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- David Bowie - Blackstar
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Bowie', 'Blackstar', 72000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Experimental', 'Jazz-Rock'], 2016, 'Último álbum de David Bowie, de 2016, publicado dos días antes de su muerte, con "★ (Blackstar)", "Lazarus", "Dollar Days" y "I Can''t Give Everything Away". Reedición de 2026 de Parlophone en LP negro de 180 gramos, con tapa negra mate y libreto. Sellado de fábrica.', ARRAY['/records/david-bowie-blackstar/1.jpg', '/records/david-bowie-blackstar/2.jpg', '/records/david-bowie-blackstar/3.jpg'], false, '2026-12-09', null, 0, false, false, '{"label":"Parlophone / ISO Records","country":"Mundial","barcode":"5021732397669","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/37956252-David-Bowie--Blackstar","specialEdition":"Reedición, 180 gramos, tapa negra mate","extras":["Libreto"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Burial - Antidawn
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Burial', 'Antidawn', 65000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient', 'Abstract', 'Experimental'], 2022, 'EP de Burial, de 2022, de 43 minutos en cinco piezas de ambient y collage sonoro, con "Strange Neighbourhood", "Antidawn", "Shadow Paradise" y "New Love". Edición de Hyperdub en LP, con código de descarga. Sellado de fábrica.', ARRAY['/records/burial-antidawn/1.jpg', '/records/burial-antidawn/2.jpg', '/records/burial-antidawn/3.jpg'], false, '2026-12-09', null, 1, false, false, '{"label":"Hyperdub","country":"Reino Unido","barcode":"5056321637680","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/21746524-Burial-Antidawn","specialEdition":"LP / EP","extras":["Código de descarga"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Talk Talk - The Colour of Spring
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Talk Talk', 'The Colour of Spring', 75000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Art Pop'], 1986, 'Tercer álbum de Talk Talk, de 1986, el del giro hacia el art rock, con "Happiness Is Easy", "I Don''t Believe in You", "Life''s What You Make It" y "April 5th". Reedición de 2026 de Parlophone en LP, 40° aniversario, cortada en half-speed por Matt Colton en Metropolis Studios. Sellado de fábrica.', ARRAY['/records/talk-talk-the-colour-of-spring/1.jpg', '/records/talk-talk-the-colour-of-spring/2.jpg', '/records/talk-talk-the-colour-of-spring/3.jpg'], false, '2026-12-09', null, 2, false, false, '{"label":"Parlophone","country":"Mundial","barcode":"5026854610610","editionYear":2026,"discogsUrl":"https://www.discogs.com/release/38094051-Talk-Talk-The-Colour-Of-Spring-","specialEdition":"Reedición, remasterizado, 40° aniversario, half-speed master"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Gun Club - Miami: fotos nuevas (no toca precio ni stock)
update records set images = ARRAY['/records/the-gun-club-miami/1.jpg', '/records/the-gun-club-miami/2.jpg', '/records/the-gun-club-miami/3.jpg', '/records/the-gun-club-miami/4.jpg']
where artist = 'The Gun Club' and album = 'Miami';

-- Verificacion: tienen que salir 6 filas.
select artist, album, price, stock, pre_order from records where created_at = '2026-12-09' order by artist, album;
