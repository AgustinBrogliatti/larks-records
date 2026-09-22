-- Larks Records -- sumo 6 discos nuevos al catalogo (drop_8, ya comprados, van a Stock)
-- Random Access Memories, Doo-Bop, Seventeen Seconds, Cure For Pain, Siamese Dream, Mellon Collie.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Daft Punk', 'Random Access Memories', 92000, 'Nuevo', null, 'Electrónica', ARRAY['Disco', 'Funk', 'Synth-pop'], 2013, 'Cuarto álbum de Daft Punk, un homenaje al disco y al funk de los 70-80 grabado con músicos e instrumentos reales, incluye Get Lucky e Instant Crush.', ARRAY['/records/daft-punk-random-access-memories/1.jpg'], false, '2026-09-21', 2, 1, false, false, '{"editionYear": 2013, "label": "Columbia", "discogsUrl": "https://www.discogs.com/release/4570366-Daft-Punk-Random-Access-Memories", "country": "UK, Europa & US", "specialEdition": "180 gramos, doble LP"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Miles Davis', 'Doo-Bop', 70000, 'Nuevo', null, 'Jazz', ARRAY['Hip Hop', 'Jazz Fusion', 'Trip Hop'], 1992, 'Último álbum de estudio de Miles Davis, publicado póstumamente, donde fusiona el jazz con el hip hop de principios de los 90 junto al productor Easy Mo Bee.', ARRAY['/records/miles-davis-doo-bop/1.jpg'], false, '2026-09-21', null, 1, false, false, '{"editionYear": 2013, "label": "Warner Bros. Records / Music On Vinyl", "discogsUrl": "https://www.discogs.com/release/4988965-Miles-Davis-Doo-Bop", "country": "Países Bajos", "specialEdition": "180 gramos, remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Cure', 'Seventeen Seconds', 70000, 'Nuevo', null, 'Rock', ARRAY['New Wave', 'Post-Punk', 'Synth-pop'], 1980, 'Segundo álbum de The Cure, el disco donde la banda vira hacia un sonido más oscuro y minimalista que sentó las bases del post-punk gótico de los 80.', ARRAY['/records/the-cure-seventeen-seconds/1.jpg'], false, '2026-09-21', null, 1, false, false, '{"editionYear": 2016, "label": "Fiction Records / Rhino", "discogsUrl": "https://www.discogs.com/release/9018165-The-Cure-Seventeen-Seconds", "country": "US", "specialEdition": "180 gramos, remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Morphine', 'Cure for Pain', 78000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock'], 1993, 'Segundo álbum de Morphine, con el bajo de dos cuerdas y el saxo barítono que definieron su sonido de "jazz-noir" y consolidaron su lugar en el rock alternativo de los 90.', ARRAY['/records/morphine-cure-for-pain/1.jpg'], false, '2026-09-21', null, 1, false, false, '{"editionYear": 2024, "label": "Rykodisc / Rhino Records", "discogsUrl": "https://www.discogs.com/release/31917505-Morphine-Cure-For-Pain", "country": "US", "barcode": "603497824557", "isGatefold": true, "specialEdition": "Remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Smashing Pumpkins', 'Siamese Dream', 94000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Shoegaze', 'Grunge'], 1993, 'Segundo álbum de Smashing Pumpkins, con capas de guitarras superpuestas y la producción de Butch Vig que lo convirtieron en un pilar del rock alternativo de los 90.', ARRAY['/records/smashing-pumpkins-siamese-dream/1.jpg'], false, '2026-09-21', 2, 1, false, false, '{"editionYear": 2025, "label": "Capitol Records / UMe / Martha''s Music", "discogsUrl": "https://www.discogs.com/release/33664920-Smashing-Pumpkins-Siamese-Dream", "country": "Europa", "barcode": "00602465173406", "isGatefold": true, "specialEdition": "180 gramos, remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Smashing Pumpkins', 'Mellon Collie And The Infinite Sadness', 230000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock'], 1995, 'Tercer álbum de Smashing Pumpkins, un doble álbum conceptual de 28 canciones que va del bombast orquestal a la balada íntima. Caja de 4LP con el álbum completo.', ARRAY['/records/smashing-pumpkins-mellon-collie/1.jpg'], false, '2026-09-21', 4, 1, false, false, '{"editionYear": 2014, "label": "Virgin", "discogsUrl": "https://www.discogs.com/release/7139534-The-Smashing-Pumpkins-Mellon-Collie-And-The-Infinite-Sadness", "country": "US", "barcode": "5099997855316", "specialEdition": "Box set 4LP, 180 gramos, remasterizado"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
