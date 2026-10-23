-- Larks Records -- fotos y fichas (23/10/2026). Datos de edicion segun Discogs; precio y stock segun el Excel.
--   * Fotos propias nuevas: Gorillaz - Plastic Beach y New Order - Substance (reemplazan la anterior).
--   * Discos nuevos en el catalogo: PJ Harvey - Rid Of Me y Pink Floyd - Wish You Were Here (Yellow Flame).
-- Se puede correr completo y repetir sin problema.

update records set images = ARRAY['/records/gorillaz-plastic-beach/1.jpg', '/records/gorillaz-plastic-beach/2.jpg', '/records/gorillaz-plastic-beach/3.jpg', '/records/gorillaz-plastic-beach/4.jpg'], price = 90000, stock = 0, description = 'Tercer álbum de Gorillaz, de 2010, con invitados como Snoop Dogg, Lou Reed, Mick Jones y Paul Simonon, y temas como "Stylo" y "On Melancholy Hill". Edición estándar en doble LP de Parlophone (2010).', edition_details = '{"label": "Parlophone", "country": "US", "barcode": "603497911608", "discogsUrl": "https://www.discogs.com/release/5813899-Gorillaz-Plastic-Beach", "editionYear": 2010, "specialEdition": "Doble LP, prensado en Alemania"}' where artist = 'Gorillaz' and album = 'Plastic Beach';
update records set images = ARRAY['/records/new-order-substance/1.jpg', '/records/new-order-substance/2.jpg', '/records/new-order-substance/3.jpg', '/records/new-order-substance/4.jpg'], price = 92000, stock = 1 where artist = 'New Order' and album = 'Substance';

-- PJ Harvey - Rid Of Me
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('PJ Harvey', 'Rid Of Me', 80000, 'Nuevo', null, 'Rock', ARRAY['Indie Rock', 'Alternative Rock', 'Noise Rock'], 1993, 'Segundo álbum de PJ Harvey, de 1993, grabado con Steve Albini, con "50 Ft Queenie", "Man-Size" y "Rub ''Til It Bleeds". Reedición de 2020 en vinilo de 180 gramos de Island Records, con funda interior impresa y código de descarga. Sellado de fábrica.', ARRAY['/records/pj-harvey-rid-of-me/1.jpg', '/records/pj-harvey-rid-of-me/2.jpg', '/records/pj-harvey-rid-of-me/3.jpg'], false, '2026-10-23', null, 1, false, false, '{"label": "Island Records", "country": "Mundial", "barcode": "602508511127", "discogsUrl": "https://www.discogs.com/release/15792475-P-J-Harvey-Rid-Of-Me", "editionYear": 2020, "specialEdition": "Reedición, 180 gramos, prensado en Alemania", "extras": ["Código de descarga", "Funda interior impresa"]}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Pink Floyd - Wish You Were Here (Yellow Flame)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Pink Floyd', 'Wish You Were Here (Yellow Flame)', 89000, 'Nuevo', null, 'Rock', ARRAY['Art Rock', 'Prog Rock'], 1975, 'Noveno álbum de Pink Floyd, de 1975, con "Shine On You Crazy Diamond", "Welcome to the Machine" y "Wish You Were Here". Edición limitada del 50 aniversario en vinilo Yellow Flame (2025), remasterizada. Sellado de fábrica.', ARRAY['/records/pink-floyd-wish-you-were-here/1.jpg', '/records/pink-floyd-wish-you-were-here/2.jpg', '/records/pink-floyd-wish-you-were-here/3.jpg'], false, '2026-10-23', null, 0, false, false, '{"label": "Columbia / Sony Music", "country": "Mundial", "barcode": "198029746310", "discogsUrl": "https://www.discogs.com/release/35906401-Pink-Floyd-Wish-You-Were-Here-", "vinylColor": "Yellow Flame (amarillo llama)", "editionYear": 2025, "specialEdition": "50 aniversario, edición limitada, remasterizado"}')
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
