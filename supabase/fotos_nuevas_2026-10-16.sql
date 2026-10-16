-- Larks Records -- fotos nuevas, precios y stock (16/10/2026). Precio y stock salen del Excel (hoja Compras/Ventas).
--   * Reemplazo total de fotos: Stereolab - Dots And Loops, Funkadelic - Maggot Brain, Massive Attack - Mezzanine.
--   * Pre-order con foto generica -> fotos propias: Sonic Youth - Daydream Nation, American Football (self-titled), Gang of Four - Entertainment!, Pixies - Surfer Rosa.
--   * Fotos que se suman a las existentes (2da en adelante): Zappa - One Size Fits All, Pixies - Bossanova, Chemical Brothers - Exit Planet Dust,
--     King Crimson - Discipline, Seefeel - Quique, Radiohead - The Bends, Tool - Undertow.
--   * Discos nuevos en el catalogo: PJ Harvey, Wilco, Pavement, System of a Down y Neutral Milk Hotel.
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/stereolab-dots-and-loops/1.jpg', '/records/stereolab-dots-and-loops/2.jpg', '/records/stereolab-dots-and-loops/3.jpg', '/records/stereolab-dots-and-loops/4.jpg'], price = 96000, stock = 4 where artist = 'Stereolab' and album = 'Dots And Loops';
update records set images = ARRAY['/records/funkadelik-maggot-brain/1.jpg', '/records/funkadelik-maggot-brain/2.jpg', '/records/funkadelik-maggot-brain/3.jpg', '/records/funkadelik-maggot-brain/4.jpg', '/records/funkadelik-maggot-brain/5.jpg'], price = 92000, stock = 0 where artist = 'Funkadelic' and album = 'Maggot Brain';
update records set images = ARRAY['/records/massive-attack-mezzanine/1.jpg', '/records/massive-attack-mezzanine/2.jpg', '/records/massive-attack-mezzanine/3.jpg', '/records/massive-attack-mezzanine/4.jpg', '/records/massive-attack-mezzanine/5.jpg'], price = 96000, stock = 1 where artist = 'Massive Attack' and album = 'Mezzanine';
update records set images = ARRAY['/records/sonic-youth-daydream-nation/1.jpg', '/records/sonic-youth-daydream-nation/2.jpg', '/records/sonic-youth-daydream-nation/3.jpg', '/records/sonic-youth-daydream-nation/4.jpg'], price = 94000, stock = 0 where artist = 'Sonic Youth' and album = 'Daydream Nation';
update records set images = ARRAY['/records/american-football-self-titled/1.jpg', '/records/american-football-self-titled/2.jpg', '/records/american-football-self-titled/3.jpg', '/records/american-football-self-titled/4.jpg'], price = 76000, stock = 1 where artist = 'American Football' and album = 'American Football';
update records set images = ARRAY['/records/gang-of-four-entertainment/1.jpg', '/records/gang-of-four-entertainment/2.jpg', '/records/gang-of-four-entertainment/3.jpg'], price = 90000, stock = 0 where artist = 'Gang of Four' and album = 'Entertainment!';
update records set images = ARRAY['/records/pixies-surfer-rosa/1.jpg', '/records/pixies-surfer-rosa/2.jpg', '/records/pixies-surfer-rosa/3.jpg', '/records/pixies-surfer-rosa/4.jpg'], price = 73000, stock = 0 where artist = 'Pixies' and album = 'Surfer Rosa';
update records set images = ARRAY['/records/zappa-one-size/1.jpg', '/records/zappa-one-size/2.jpg', '/records/zappa-one-size/3.jpg'], price = 78000, stock = 1 where artist = 'Frank Zappa' and album = 'One Size Fits All';
update records set images = ARRAY['/records/pixies-bossanova/1.jpg', '/records/pixies-bossanova/2.jpg', '/records/pixies-bossanova/3.jpg', '/records/pixies-bossanova/4.jpg'], price = 76000, stock = 1 where artist = 'Pixies' and album = 'Bossanova';
update records set images = ARRAY['/records/chemical-brothers-exit-planet-dust/1.jpg', '/records/chemical-brothers-exit-planet-dust/2.jpg', '/records/chemical-brothers-exit-planet-dust/3.jpg', '/records/chemical-brothers-exit-planet-dust/4.jpg'], price = 86000, stock = 2 where artist = 'The Chemical Brothers' and album = 'Exit Planet Dust';
update records set images = ARRAY['/records/king-crimson-discipline/1.jpg', '/records/king-crimson-discipline/2.jpg'], price = 80000, stock = 1 where artist = 'King Crimson' and album = 'Discipline';
update records set images = ARRAY['/records/seefeel-quique/1.jpg', '/records/seefeel-quique/2.jpg', '/records/seefeel-quique/3.jpg', '/records/seefeel-quique/4.jpg'], price = 92000, stock = 1 where artist = 'Seefeel' and album = 'Quique';
update records set images = ARRAY['/records/radiohead-the-bends/1.jpg', '/records/radiohead-the-bends/2.jpg', '/records/radiohead-the-bends/3.jpg', '/records/radiohead-the-bends/4.jpg', '/records/radiohead-the-bends/5.jpg'], price = 86000, stock = 2 where artist = 'Radiohead' and album = 'The Bends';
update records set images = ARRAY['/records/tool-undertow/1.jpg', '/records/tool-undertow/2.jpg', '/records/tool-undertow/3.jpg'], price = 80000, stock = 2 where artist = 'Tool' and album = 'Undertow';

-- PJ Harvey - Stories From The City, Stories From The Sea
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('PJ Harvey', 'Stories From The City, Stories From The Sea', 80000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Indie Rock'], 2000, 'Quinto álbum de PJ Harvey, de 2000, con "Big Exit", "A Place Called Home" y "This Is Love", y el dúo con Thom Yorke en "This Mess We''re In". Grabado entre Nueva York y Londres, ganó el Mercury Prize. Sellado de fábrica.', ARRAY['/records/pj-harvey-stories-from-the-city/1.jpg', '/records/pj-harvey-stories-from-the-city/2.jpg', '/records/pj-harvey-stories-from-the-city/3.jpg', '/records/pj-harvey-stories-from-the-city/4.jpg'], false, '2026-10-16', null, 2, false, false, '{"label": "Island / Universal", "country": "Europa", "barcode": "602508985416"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Wilco - Yankee Hotel Foxtrot
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Wilco', 'Yankee Hotel Foxtrot', 80000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Indie Rock', 'Experimental'], 2002, 'Cuarto álbum de Wilco, de 2002, con "I Am Trying to Break Your Heart", "Jesus, Etc." y "Heavy Metal Drummer". Un clásico del rock alternativo, mezclado por Jim O''Rourke. Reedición remasterizada en doble LP de Nonesuch (2022). Sellado de fábrica.', ARRAY['/records/wilco-yankee-hotel-foxtrot/1.jpg', '/records/wilco-yankee-hotel-foxtrot/2.jpg', '/records/wilco-yankee-hotel-foxtrot/3.jpg', '/records/wilco-yankee-hotel-foxtrot/4.jpg', '/records/wilco-yankee-hotel-foxtrot/5.jpg'], false, '2026-10-16', 2, 1, false, false, '{"editionYear": 2022, "label": "Nonesuch", "country": "Europa", "barcode": "075597910605", "specialEdition": "Original album, remastered"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Pavement - Crooked Rain, Crooked Rain
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pavement', 'Crooked Rain, Crooked Rain', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Lo-Fi'], 1994, 'Segundo álbum de Pavement, de 1994, con "Cut Your Hair", "Gold Soundz" y "Range Life". Uno de los discos fundamentales del indie rock de los 90. Sellado de fábrica.', ARRAY['/records/pavement-crooked-rain-crooked-rain/1.jpg', '/records/pavement-crooked-rain-crooked-rain/2.jpg', '/records/pavement-crooked-rain-crooked-rain/3.jpg', '/records/pavement-crooked-rain-crooked-rain/4.jpg', '/records/pavement-crooked-rain-crooked-rain/5.jpg'], false, '2026-10-16', null, 1, false, false, '{"label": "Matador", "barcode": "744861007906"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- System of a Down - Toxicity
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('System of a Down', 'Toxicity', 70000, 'Nuevo', null, 'Rock', ARRAY['Alternative Metal', 'Nu Metal'], 2001, 'Segundo álbum de System of a Down, de 2001, con "Chop Suey!", "Toxicity" y "Aerials". Metal alternativo con raíces armenias, intenso y melódico a la vez. Sellado de fábrica.', ARRAY['/records/system-of-a-down-toxicity/1.jpg', '/records/system-of-a-down-toxicity/2.jpg', '/records/system-of-a-down-toxicity/3.jpg', '/records/system-of-a-down-toxicity/4.jpg'], false, '2026-10-16', null, 1, false, false, '{"barcode": "190758655918"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Neutral Milk Hotel - In the Aeroplane Over the Sea
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Neutral Milk Hotel', 'In the Aeroplane Over the Sea', 70000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Lo-Fi', 'Folk Rock'], 1998, 'Segundo y último álbum de Neutral Milk Hotel, de 1998, con "Holland, 1945", "Two-Headed Boy" y el tema que da título al disco. Un clásico del indie rock, con las letras de Jeff Mangum inspiradas en Ana Frank. Sellado de fábrica.', ARRAY['/records/neutral-milk-hotel-in-the-aeroplane-over-the-sea/1.jpg', '/records/neutral-milk-hotel-in-the-aeroplane-over-the-sea/2.jpg', '/records/neutral-milk-hotel-in-the-aeroplane-over-the-sea/3.jpg', '/records/neutral-milk-hotel-in-the-aeroplane-over-the-sea/4.jpg'], false, '2026-10-16', null, 1, false, false, '{"label": "Merge Records", "country": "US", "barcode": "673855013619"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
