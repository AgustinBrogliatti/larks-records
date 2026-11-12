-- Larks Records -- Thievery Corporation: The Mirror Conspiracy (stock 1) y Saudade (stock 0, agotado) (12/11/2026).
-- Fichas segun Discogs. Se puede correr completo y repetir sin problema.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Thievery Corporation', 'The Mirror Conspiracy', 80000, 'Nuevo', null, 'Electrónica', ARRAY['Downtempo', 'Bossa Nova', 'Future Jazz'], 2000, 'Segundo álbum de Thievery Corporation, de 2000, con "Lebanese Blonde", "Air Batucada", "So Com Voce" junto a Bebel Gilberto y "The Hong Kong Triad", un viaje entre downtempo, bossa nova y jazz. Reedición de 2022 de Primary Wave Music en doble LP con tapa gatefold. Sellado de fábrica.', ARRAY['/records/thievery-corporation-the-mirror-conspiracy/1.jpg', '/records/thievery-corporation-the-mirror-conspiracy/2.jpg', '/records/thievery-corporation-the-mirror-conspiracy/3.jpg'], false, '2026-11-12', 2, 1, false, false, '{"label":"Primary Wave Music","country":"Europa","barcode":"792755850039","editionYear":2022,"discogsUrl":"https://www.discogs.com/release/25337914-Thievery-Corporation-The-Mirror-Conspiracy","specialEdition":"Reedición, tapa gatefold"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Thievery Corporation', 'Saudade', 74000, 'Nuevo', null, 'Electrónica', ARRAY['Bossa Nova', 'Downtempo'], 2014, 'Álbum de Thievery Corporation de 2014, un disco de bossa nova y sonidos de bandas sonoras, con voces de Lou Lou Ghelichkhani, Karina Zeviani y Elin Melgarejo, y temas como "Décollage", "Firelight" y "Le Coeur". Reedición de 2024 por los 10 años, en vinilo azul translúcido. Sellado de fábrica.', ARRAY['/records/thievery-corporation-saudade/1.jpg', '/records/thievery-corporation-saudade/2.jpg', '/records/thievery-corporation-saudade/3.jpg', '/records/thievery-corporation-saudade/4.jpg'], false, '2026-11-12', null, 0, false, false, '{"label":"Eighteenth Street Lounge Music / Primary Wave Music","country":"Mundial","barcode":"792755858967","editionYear":2024,"discogsUrl":"https://www.discogs.com/release/30161165-Thievery-Corporation-Saudade","specialEdition":"Reedición 10° aniversario, vinilo azul translúcido"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
