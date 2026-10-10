-- Larks Records -- discos ya vendidos que quedan en la web como "vendido" (stock 0), con fecha 6/10/2026:
--   * The Chemical Brothers - Dig Your Own Hole (vendido a Patricio; ya estaba como pre-order, ahora con fotos propias).
--   * Nico - Camera Obscura (vendido a Thiago) y Gentle Giant - The Power and the Glory (vendido a Gonza): altas nuevas.
-- Upsert por (artist, album): corre completo en el SQL Editor, se puede repetir sin problema.

-- The Chemical Brothers - Dig Your Own Hole
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Chemical Brothers', 'Dig Your Own Hole', 94000, 'Nuevo', null, 'Electrónica', ARRAY['Breakbeat', 'Techno', 'Big Beat'], 1997, 'Segundo álbum de The Chemical Brothers, con "Block Rockin'' Beats", "Setting Sun" (con Noel Gallagher) y "Elektrobank", el disco que consagró el big beat como sonido dominante de fin de siglo. Reedición en doble LP de 2016, con funda gatefold y código de descarga.', ARRAY['/records/chemical-brothers-dig-your-own-hole/1.jpg', '/records/chemical-brothers-dig-your-own-hole/2.jpg', '/records/chemical-brothers-dig-your-own-hole/3.jpg'], false, '2026-10-06', 2, 0, false, false, '{"editionYear": 2016, "label": "Freestyle Dust / Virgin", "discogsUrl": "https://www.discogs.com/release/9250776-The-Chemical-Brothers-Dig-Your-Own-Hole", "country": "Europa", "barcode": "724384295011", "isGatefold": true, "extras": ["Código de descarga"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Nico - Camera Obscura
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Nico', 'Camera Obscura', 85000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Avant-Garde'], 1985, 'Último álbum de estudio de Nico, de 1985, grabado junto a The Faction y producido por John Cale: un disco oscuro y de vanguardia, con "Camera Obscura", "Tananore" y "My Heart Is Empty". Edición limitada de Record Store Day 2022 en vinilo azul, 1.500 copias.', ARRAY['/records/nico-camera-obscura/1.jpg', '/records/nico-camera-obscura/2.jpg', '/records/nico-camera-obscura/3.jpg'], false, '2026-10-06', null, 0, false, false, '{"editionYear": 2022, "label": "Beggars Archive", "discogsUrl": "https://www.discogs.com/release/22979684-Nico-3-The-Faction-Camera-Obscura", "country": "Europa", "vinylColor": "Azul", "barcode": "607618928216", "specialEdition": "Record Store Day 2022, edición limitada a 1.500 copias, remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Gentle Giant - The Power and the Glory
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gentle Giant', 'The Power and the Glory', 74000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock'], 1974, 'Álbum conceptual de Gentle Giant, de 1974, sobre el poder y su corrupción, con "Proclamation", "Cogs in Cogs" y "The Face". Reedición remasterizada de 2014 (Alucard) con funda gatefold, mezclada por Steven Wilson y con una pista oculta al final.', ARRAY['/records/gentle-giant-power-and-the-glory/1.jpg', '/records/gentle-giant-power-and-the-glory/2.jpg'], false, '2026-10-06', null, 0, false, false, '{"editionYear": 2014, "label": "Alucard", "discogsUrl": "https://www.discogs.com/release/6004767-Gentle-Giant-The-Power-And-The-Glory", "country": "US", "barcode": "804471000237", "isGatefold": true, "specialEdition": "Remasterizado, mezclado por Steven Wilson, con pista oculta"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
