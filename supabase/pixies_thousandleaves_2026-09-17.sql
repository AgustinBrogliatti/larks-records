-- Larks Records -- sumo 2 discos nuevos al catalogo (ya comprados, van a Stock)
-- Pixies - Bossanova y Sonic Youth - A Thousand Leaves.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pixies', 'Bossanova', 76000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock', 'Indie Rock', 'Noise Rock'], 1990, 'Tercer álbum de Pixies, con Velouria y Dig For Fire, donde la banda vira hacia sonoridades más surf y espaciales sin perder la tensión ruidosa que los define.', ARRAY['/records/pixies-bossanova/1.jpg'], false, '2026-09-17', null, 1, false, false, '{"editionYear": 2008, "label": "4AD", "discogsUrl": "https://www.discogs.com/release/1899480-Pixies-Bossanova", "country": "UK", "barcode": "652637001013", "specialEdition": "180 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Sonic Youth', 'A Thousand Leaves', 84000, 'Nuevo', null, 'Rock', ARRAY['Noise Rock', 'Experimental', 'Indie Rock'], 1998, 'Undécimo álbum de Sonic Youth, grabado en su propio estudio y con canciones extensas e hipnóticas que combinan afinaciones alternativas con pasajes de ruido e improvisación.', ARRAY['/records/sonic-youth-a-thousand-leaves/1.jpg'], false, '2026-09-17', 2, 1, false, false, '{"editionYear": 2016, "label": "DGC / UMe", "discogsUrl": "https://www.discogs.com/release/9153373-Sonic-Youth-A-Thousand-Leaves", "country": "US", "barcode": "602547431042", "specialEdition": "Remasterizado de los masters analógicos originales, incluye descarga digital"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
