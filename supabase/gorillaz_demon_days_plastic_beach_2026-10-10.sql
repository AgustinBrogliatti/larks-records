-- Larks Records -- sumo 2 discos de Gorillaz al catalogo como 'a pedido': Demon Days y Plastic Beach (doble LP).
-- Upsert por (artist, album): corre completo en el SQL Editor, se puede repetir sin problema.

-- Gorillaz - Demon Days
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gorillaz', 'Demon Days', 92800, 'Nuevo', null, 'Electrónica', ARRAY['Trip Hop', 'Alternative Rock', 'Pop Rap'], 2005, 'Segundo álbum de Gorillaz, de 2005, un disco conceptual entre el hip hop, el trip hop y el pop alternativo, con "Feel Good Inc.", "Dare" y "Dirty Harry". Edición en doble LP de Warner Records / Parlophone (2018).', ARRAY['/records/gorillaz-demon-days/1.jpg'], false, '2026-10-10', 2, 1, true, false, '{"editionYear": 2018, "label": "Warner Records / Parlophone", "barcode": "724387383814"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Gorillaz - Plastic Beach
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Gorillaz', 'Plastic Beach', 88500, 'Nuevo', null, 'Electrónica', ARRAY['Art Pop', 'Synth-pop', 'Alternative Rock'], 2010, 'Tercer álbum de Gorillaz, de 2010, con invitados como Snoop Dogg, Lou Reed, Mick Jones y Paul Simonon, y temas como "Stylo" y "On Melancholy Hill". Edición estándar en doble LP de Warner Records / Parlophone (2010).', ARRAY['/records/gorillaz-plastic-beach/1.jpg'], false, '2026-10-10', 2, 1, true, false, '{"editionYear": 2010, "label": "Warner Records / Parlophone", "barcode": "603497911608"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
