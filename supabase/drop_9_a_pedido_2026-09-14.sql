-- Larks Records — drop_9: sumo al catálogo "a pedido" (preOrder) 8 títulos
-- nuevos, todavía no comprados: Gorillaz, Depeche Mode - Music For The
-- Masses, Radiohead - Hail To The Thief, Harmonia - Musik Von Harmonia,
-- Sonic Youth - Rather Ripped, Seefeel - Quique y Stereolab - Cobra And
-- Phases.../Emperor Tomato Ketchup. No llevan record_costs porque todavía
-- no se compraron. Correr en el SQL Editor. Es upsert (matchea por
-- artist+album): no duplica ni afecta a ningún otro disco de la tabla.
--
-- (Corrección: la primera versión de este script tenía stock = null, que
-- la tabla no permite (columna NOT NULL) y tiró error. Ahora va en 1,
-- misma convención que el resto de los "a pedido" del catálogo.)
--
-- Nota: del resto de la lista que me pasaste (De La Soul, Dots And Loops,
-- Transient Noise, Tago Mago, Zappa x2, Funkadelic, Undertow, Daydream
-- Nation, The Bends) NO cargo nada porque ya estaban en el catálogo — los
-- dejo intactos, vos manejás esos precios desde la web.
--
-- Pendiente: Stereolab - Instant Holograms On Metal Film tenía foto en
-- drop_8 pero no me pasaste precio ni costo — no está en este script.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Gorillaz', 'Gorillaz', 86000, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop','Pop Rap','Leftfield'], 2001, 'Álbum debut de Gorillaz, el proyecto animado de Damon Albarn y Jamie Hewlett, que mezcla hip hop, dub y pop electrónico con invitados como Del The Funky Homosapien e Ibrahim Ferrer.', ARRAY['/records/gorillaz-gorillaz/1.jpg'], false, '2026-09-14', 2, 1, true, false, '{"editionYear":2015,"label":"Parlophone","discogsUrl":"https://www.discogs.com/release/6880569","country":"Europa","isGatefold":true}'::jsonb),
  ('Depeche Mode', 'Music For The Masses', 78000, 'Nuevo', null, 'Electrónica', ARRAY['Synth-pop'], 1987, 'Sexto álbum de Depeche Mode, el disco que los catapultó al estrellato masivo en Estados Unidos, con el synth-pop oscuro y las texturas industriales que definieron su sonido de fines de los 80.', ARRAY['/records/depeche-mode-music-for-the-masses/1.jpg'], false, '2026-09-14', null, 1, true, false, '{"editionYear":2025,"label":"Mute / Columbia","discogsUrl":"https://www.discogs.com/release/33600936","country":"US","barcode":"198028411219","isGatefold":true,"specialEdition":"Remasterizado"}'::jsonb),
  ('Radiohead', 'Hail To The Thief', 98000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock','Experimental'], 2003, 'Sexto álbum de Radiohead, un regreso a estructuras de canción más directas después de Kid A y Amnesiac, sin perder la experimentación electrónica. Edición doble a 45 RPM para mayor fidelidad de sonido.', ARRAY['/records/radiohead-hail-to-the-thief/1.jpg'], false, '2026-09-14', 2, 1, true, false, '{"editionYear":2022,"label":"XL Recordings","discogsUrl":"https://www.discogs.com/release/25815409","country":"Europa","isGatefold":true,"specialEdition":"Edición a 45 RPM"}'::jsonb),
  ('Harmonia', 'Musik Von Harmonia', 75000, 'Nuevo', null, 'Rock', ARRAY['Krautrock'], 1974, 'Álbum debut de Harmonia, el súper grupo krautrock formado por Michael Rother (Neu!) y Dieter Moebius y Hans-Joachim Roedelius (Cluster). Uno de los discos más influyentes de la música electrónica y ambient de los 70.', ARRAY['/records/harmonia-musik-von-harmonia/1.jpg'], false, '2026-09-14', null, 1, true, false, '{"editionYear":2015,"label":"Grönland Records / Brain","discogsUrl":"https://www.discogs.com/release/7693949","country":"Alemania","barcode":"5060238632058","isGatefold":true,"specialEdition":"Remasterizado, funda troquelada según edición original"}'::jsonb),
  ('Sonic Youth', 'Rather Ripped', 74000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock','Indie Rock'], 2006, 'Decimocuarto álbum de Sonic Youth, con canciones más cortas y melódicas que su obra anterior, sin resignar la afinación alternativa y el ruido controlado que los define.', ARRAY['/records/sonic-youth-rather-ripped/1.jpg'], false, '2026-09-14', null, 1, true, false, '{"editionYear":2016,"label":"Geffen Records","discogsUrl":"https://www.discogs.com/release/8771646","country":"US","specialEdition":"Remasterizado"}'::jsonb),
  ('Seefeel', 'Quique', 92000, 'Nuevo', null, 'Electrónica', ARRAY['Ambient','Shoegaze','Dub'], 1993, 'Álbum debut de Seefeel, un puente entre el shoegaze y la electrónica ambient que se adelantó varios años al post-rock y al IDM de fines de los 90.', ARRAY['/records/seefeel-quique/1.jpg'], false, '2026-09-14', 2, 1, true, false, '{"editionYear":2025,"label":"Too Pure","discogsUrl":"https://www.discogs.com/release/33539187","country":"UK","barcode":"6449180374 15"}'::jsonb),
  ('Stereolab', 'Cobra And Phases Group Play Voltage In The Milky Night', 94000, 'Nuevo', null, 'Rock', ARRAY['Experimental','Indie Rock'], 1999, 'Séptimo álbum de Stereolab, con la producción de Jim O''Rourke y John McEntire, que profundiza el costado más experimental y orquestal de la banda. Reedición doble remasterizada.', ARRAY['/records/stereolab-cobra-and-phases/1.jpg'], false, '2026-09-14', 2, 1, true, false, '{"editionYear":2025,"label":"Duophonic Ultra High Frequency Disks / Warp Records","discogsUrl":"https://www.discogs.com/release/33268086","country":"UK & Europa","specialEdition":"Remasterizado"}'::jsonb),
  ('Stereolab', 'Emperor Tomato Ketchup', 94000, 'Nuevo', null, 'Rock', ARRAY['Experimental','Indie Rock'], 1996, 'Quinto álbum de Stereolab, considerado por muchos su obra cumbre: motorik krautrock, melodías pop y letras políticas envueltas en analógicos vintage.', ARRAY['/records/stereolab-emperor-tomato-ketchup/1.jpg'], false, '2026-09-14', 2, 1, true, false, '{"editionYear":2025,"label":"Duophonic Ultra High Frequency Disks / Warp Records","discogsUrl":"https://www.discogs.com/release/33267690","country":"UK, Europa & US","specialEdition":"Remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price,
  condition = excluded.condition,
  condition_grade = excluded.condition_grade,
  genre = excluded.genre,
  subgenres = excluded.subgenres,
  year = excluded.year,
  description = excluded.description,
  images = excluded.images,
  featured = excluded.featured,
  disc_count = excluded.disc_count,
  stock = excluded.stock,
  pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon,
  edition_details = excluded.edition_details;
