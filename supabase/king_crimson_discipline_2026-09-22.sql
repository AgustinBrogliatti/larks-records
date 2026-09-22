-- Larks Records -- sumo King Crimson - Discipline al catalogo (ya comprado, va a Stock)

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('King Crimson', 'Discipline', 80000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock'], 1981, 'Octavo álbum de King Crimson, el disco que reinició la banda con una formación nueva y un sonido angular de polirritmias e interlocking guitars, entre el rock progresivo y el post-punk.', ARRAY['/records/king-crimson-discipline/1.jpg'], false, '2026-09-22', null, 1, false, false, '{"editionYear": 2022, "label": "Discipline Global Mobile / Panegyric / Inner Knot", "discogsUrl": "https://www.discogs.com/release/24968023-King-Crimson-Discipline", "country": "Worldwide", "barcode": "633367794512", "specialEdition": "200 gramos super heavyweight, 40th Anniversary Edition, mezclas estéreo de Steven Wilson y Robert Fripp"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
