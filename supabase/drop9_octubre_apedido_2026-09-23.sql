-- Larks Records -- sumo 3 discos nuevos al catalogo como 'a pedido' (drop9_octubre)
-- Chemical Brothers - Dig Your Own Hole, Robert Wyatt - Rock Bottom, Mazzy Star - So Tonight That I Might See

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Chemical Brothers', 'Dig Your Own Hole', 94000, 'Nuevo', null, 'Electrónica', ARRAY['Breakbeat', 'Techno', 'Big Beat'], 1997, 'Segundo álbum de The Chemical Brothers, con "Block Rockin'' Beats" y "Setting Sun" (con Noel Gallagher), el disco que consagró el big beat como sonido dominante de fin de siglo.', ARRAY['/records/chemical-brothers-dig-your-own-hole/1.jpg'], false, '2026-09-23', 2, 1, true, false, '{"editionYear": 2016, "label": "Freestyle Dust / Virgin", "discogsUrl": "https://www.discogs.com/release/9250776-The-Chemical-Brothers-Dig-Your-Own-Hole", "country": "Europa", "barcode": "724384295011", "isGatefold": true}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Robert Wyatt', 'Rock Bottom', 80000, 'Nuevo', null, 'Rock', ARRAY['Prog Rock', 'Avant-Garde', 'Psychedelic Rock'], 1974, 'Primer álbum de Robert Wyatt tras el accidente que lo dejó parapléjico, una obra maestra frágil y experimental del post-Canterbury con "Sea Song" como punto más alto.', ARRAY['/records/robert-wyatt-rock-bottom/1.jpg'], false, '2026-09-23', null, 1, true, false, '{"editionYear": 2010, "label": "Domino", "discogsUrl": "https://www.discogs.com/release/2555856-Robert-Wyatt-Rock-Bottom", "country": "US", "barcode": "801390020018", "specialEdition": "Edición limitada de 2000 copias, incluye CD del álbum"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Mazzy Star', 'So Tonight That I Might See', 76000, 'Nuevo', null, 'Rock', ARRAY['Dream Pop', 'Shoegaze', 'Alternative Rock'], 1993, 'Segundo álbum de Mazzy Star, con "Fade Into You" como faro, un disco hipnótico entre el dream pop y el desierto sonoro que define a la banda.', ARRAY['/records/mazzy-star-so-tonight-that-i-might-see/1.jpg'], false, '2026-09-23', null, 1, true, false, '{"editionYear": 2017, "label": "Capitol Records / UMe", "discogsUrl": "https://www.discogs.com/release/10822495-Mazzy-Star-So-Tonight-That-I-Might-See", "country": "US", "barcode": "602557537574", "specialEdition": "The Capitol Records 75th Anniversary Collection"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
