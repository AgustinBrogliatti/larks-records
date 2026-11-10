-- Larks Records -- David Bowie - Heroes, 10/11/2026.
-- Ficha segun Discogs (release 36626881): reedicion 2025 de Parlophone.
-- Se puede correr completo y repetir sin problema.

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Bowie', 'Heroes', 75000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Experimental'], 1977, 'Álbum de David Bowie de 1977, el segundo de su trilogía berlinesa junto a Brian Eno y Tony Visconti, grabado en los estudios Hansa junto al Muro. Con "Heroes", "Beauty and the Beast", "V-2 Schneider" y "Sense of Doubt", y Robert Fripp en la guitarra. Reedición de 2025 de Parlophone en LP, prensada en Alemania, con inserto con letras y créditos y funda interior blanca con esquinas cortadas. Sellado de fábrica.', ARRAY['/records/david-bowie-heroes/1.jpg', '/records/david-bowie-heroes/2.jpg', '/records/david-bowie-heroes/3.jpg', '/records/david-bowie-heroes/4.jpg'], false, '2026-11-10', null, 1, false, false, '{"label":"Parlophone","country":"Alemania","barcode":"0190295842840","editionYear":2025,"discogsUrl":"https://www.discogs.com/release/36626881-David-Bowie-Heroes","specialEdition":"Reedición","extras":["Inserto con letras y créditos","Funda interior blanca con esquinas cortadas"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
