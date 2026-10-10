-- Larks Records -- drop 10 octubre (9/10/2026): llegaron los discos que estaban en camino.
--
-- Todos quedan con created_at = 2026-10-09, asi suben al principio del catalogo.
--   * Ya estaban en el sitio (se actualizan fotos propias, edicion segun Discogs, precio y stock):
--     Aphex Twin - Selected Ambient Works 85-92 (stock 2), Kraftwerk - The Man-Machine (sale de pre-order, stock 2),
--     Tool - Undertow (reedicion 2025, stock 2) y Mazzy Star - So Tonight That I Might See (sale de pre-order).
--   * Nuevos: Can - Soundtracks, The Cure - Faith, Tame Impala - Currents, David Bowie - The Rise and Fall of
--     Ziggy Stardust, Fishmans - Uchu Nippon Setagaya (CD, stock 0: ya reservado), Slowdive - Souvlaki y
--     The Flaming Lips - Yoshimi Battles the Pink Robots.
-- Es un upsert por (artist, album): corre completo en el SQL Editor, se puede repetir sin problema.

-- Aphex Twin - Selected Ambient Works 85-92
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Aphex Twin', 'Selected Ambient Works 85-92', 96000, 'Nuevo', null, 'Electrónica', ARRAY['IDM', 'Ambient', 'Techno'], 1992, 'Primer álbum de Aphex Twin, de 1992, y pilar fundamental del ambient y el IDM, con "Xtal", "Tha" y "Heliosphan". Reedición remasterizada en doble LP de Apollo (2021), con inscripciones grabadas a mano en los surcos finales de las cuatro caras.', ARRAY['/records/aphex-twin-saw-85-92/1.jpg', '/records/aphex-twin-saw-85-92/2.jpg', '/records/aphex-twin-saw-85-92/3.jpg'], false, '2026-10-09', 2, 2, false, false, '{"editionYear": 2021, "label": "Apollo (R&S Records)", "discogsUrl": "https://www.discogs.com/release/17164261-Aphex-Twin-Selected-Ambient-Works-85-92", "country": "UK", "barcode": "5055274703046", "specialEdition": "Remasterizado, corte en Metropolis Mastering"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Kraftwerk - The Man-Machine
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Kraftwerk', 'The Man-Machine', 79000, 'Nuevo', null, 'Electrónica', ARRAY['Electro', 'Synth-pop'], 1978, 'Uno de los discos más influyentes del synth-pop y la música electrónica, con "The Model" y "The Robots". Reedición remasterizada en vinilo de 180 gramos, con libro de 16 páginas. Sellado de fábrica.', ARRAY['/records/kraftwerk-man-machine/1.jpg', '/records/kraftwerk-man-machine/2.jpg', '/records/kraftwerk-man-machine/3.jpg', '/records/kraftwerk-man-machine/4.jpg'], false, '2026-10-09', null, 2, false, false, '{"editionYear": 2015, "label": "Kling Klang / Parlophone", "discogsUrl": "https://www.discogs.com/release/7000973-Kraftwerk-The-ManMachine", "country": "Europa", "barcode": "5099996602218", "specialEdition": "Remasterizado, 180 gramos", "extras": ["Libro de 16 páginas", "Sobre interior ilustrado"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Tool - Undertow
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Tool', 'Undertow', 80000, 'Nuevo', null, 'Rock', ARRAY['Hard Rock', 'Prog Rock', 'Progressive Metal'], 1993, 'Álbum debut de Tool, producido junto a Sylvia Massy: un disco denso y oscuro que sentó las bases del metal progresivo de la banda, con "Sober" y "Prison Sex" como puntas de lanza. Reedición en vinilo doble de 2025 (Volcano / Tool Dissectional), con la advertencia Parental Advisory impresa directamente en la tapa. Sellado de fábrica.', ARRAY['/records/tool-undertow/1.jpg', '/records/tool-undertow/2.jpg'], false, '2026-10-09', 2, 2, false, false, '{"editionYear": 2025, "label": "Volcano / Tool Dissectional", "discogsUrl": "https://www.discogs.com/release/33696378-Tool-2-Undertow", "country": "US", "barcode": "614223105215", "specialEdition": "Reedición 2025, doble LP", "extras": ["Fundas interiores de papel blanco"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Mazzy Star - So Tonight That I Might See
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Mazzy Star', 'So Tonight That I Might See', 76000, 'Nuevo', null, 'Rock', ARRAY['Dream Pop', 'Shoegaze', 'Alternative Rock'], 1993, 'Segundo álbum de Mazzy Star, con "Fade Into You" como faro, un disco hipnótico entre el dream pop y el desierto sonoro que define a la banda.', ARRAY['/records/mazzy-star-so-tonight-that-i-might-see/1.jpg', '/records/mazzy-star-so-tonight-that-i-might-see/2.jpg', '/records/mazzy-star-so-tonight-that-i-might-see/3.jpg'], false, '2026-10-09', null, 1, false, false, '{"editionYear": 2017, "label": "Capitol Records / UMe", "discogsUrl": "https://www.discogs.com/release/37385718-Mazzy-Star-So-Tonight-That-I-Might-See", "country": "Canadá", "barcode": "602557537574", "specialEdition": "180 gramos"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Can - Soundtracks
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Can', 'Soundtracks', 84000, 'Nuevo', null, 'Rock', ARRAY['Krautrock', 'Experimental', 'Soundtrack'], 1970, 'Álbum de 1970 con la música que Can compuso para cine, con "Mother Sky", de más de 14 minutos, como pieza central y las voces de Malcolm Mooney y Damo Suzuki. Reedición remasterizada en vinilo violeta transparente de Spoon Records (2022), con código de descarga.', ARRAY['/records/can-soundtracks/1.jpg', '/records/can-soundtracks/2.jpg', '/records/can-soundtracks/3.jpg', '/records/can-soundtracks/4.jpg'], false, '2026-10-09', null, 1, false, false, '{"editionYear": 2022, "label": "Spoon Records (Mute)", "discogsUrl": "https://www.discogs.com/release/22836851-Can-Soundtracks", "country": "US y Canadá", "vinylColor": "Violeta transparente", "barcode": "724596942536", "specialEdition": "Remasterizado, vinilo violeta transparente", "extras": ["Código de descarga impreso en la funda interior"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Cure - Faith
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Cure', 'Faith', 78000, 'Nuevo', null, 'Rock', ARRAY['Post-Punk', 'Goth Rock', 'New Wave'], 1981, 'Tercer álbum de The Cure, de 1981: un disco lento, sombrío y atmosférico, con "The Holy Hour", "Primary" y "All Cats Are Grey". Reedición remasterizada en vinilo de 180 gramos.', ARRAY['/records/the-cure-faith/1.jpg', '/records/the-cure-faith/2.jpg', '/records/the-cure-faith/3.jpg', '/records/the-cure-faith/4.jpg'], false, '2026-10-09', null, 1, false, false, '{"label": "Elektra / Rhino Records", "discogsUrl": "https://www.discogs.com/release/28583623-The-Cure-Faith", "country": "US", "barcode": "081227981631", "specialEdition": "Remasterizado, 180 gramos, prensado en República Checa"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Tame Impala - Currents
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Tame Impala', 'Currents', 85000, 'Nuevo', null, 'Rock', ARRAY['Psychedelic Rock', 'Indie Pop', 'Synth-pop'], 2015, 'Tercer álbum de Tame Impala, de 2015, donde Kevin Parker se pasa al synth-pop psicodélico, con "Let It Happen", "The Less I Know the Better" y "Eventually". Edición en doble LP con funda gatefold texturada.', ARRAY['/records/tame-impala-currents/1.jpg', '/records/tame-impala-currents/2.jpg', '/records/tame-impala-currents/3.jpg'], false, '2026-10-09', 2, 1, false, false, '{"editionYear": 2023, "label": "Interscope Records", "discogsUrl": "https://www.discogs.com/release/26698010-Tame-Impala-Currents", "country": "US", "barcode": "602547306777", "isGatefold": true, "specialEdition": "Doble LP, funda gatefold texturada"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- David Bowie - The Rise and Fall of Ziggy Stardust and the Spiders from Mars
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('David Bowie', 'The Rise and Fall of Ziggy Stardust and the Spiders from Mars', 70000, 'Nuevo', null, 'Rock', ARRAY['Glam', 'Art Rock'], 1972, 'El álbum con el que David Bowie se transformó en Ziggy Stardust, con "Starman", "Moonage Daydream" y "Rock ''n'' Roll Suicide". Reedición remasterizada en vinilo de 180 gramos, prensada en 2025, con funda interior con letras.', ARRAY['/records/david-bowie-ziggy-stardust/1.jpg', '/records/david-bowie-ziggy-stardust/2.jpg', '/records/david-bowie-ziggy-stardust/3.jpg'], false, '2026-10-09', null, 1, false, false, '{"editionYear": 2025, "label": "Parlophone", "discogsUrl": "https://www.discogs.com/release/36439725-David-Bowie-The-Rise-And-Fall-Of-Ziggy-Stardust-And-The-Spiders-From-Mars", "country": "Europa", "barcode": "825646287376", "specialEdition": "Remasterizado en 2016, 180 gramos, repress 2025", "extras": ["Funda interior con letras"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Fishmans - Uchu Nippon Setagaya (CD)
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Fishmans', 'Uchu Nippon Setagaya (CD)', 55000, 'Nuevo', null, 'Rock', ARRAY['Dub', 'Rocksteady', 'J-pop'], 1997, 'Álbum en vivo de Fishmans, publicado en 1997, uno de los discos más queridos del dub y la psicodelia japonesa. Edición en CD remasterizado (SHM-CD) de 2016, con obi, folleto de 6 páginas e inserto de 8 páginas.', ARRAY['/records/fishmans-uchu-nippon-setagaya/1.jpg', '/records/fishmans-uchu-nippon-setagaya/2.jpg', '/records/fishmans-uchu-nippon-setagaya/3.jpg', '/records/fishmans-uchu-nippon-setagaya/4.jpg', '/records/fishmans-uchu-nippon-setagaya/5.jpg', '/records/fishmans-uchu-nippon-setagaya/6.jpg'], false, '2026-10-09', null, 0, false, false, '{"editionYear": 2016, "label": "Universal Music (Polydor)", "discogsUrl": "https://www.discogs.com/release/13419788-Fishmans-%E5%AE%87%E5%AE%99-%E6%97%A5%E6%9C%AC-%E4%B8%96%E7%94%B0%E8%B0%B7-Uchu-Nippon-Setagaya", "country": "Japón", "barcode": "4988031173534", "specialEdition": "CD remasterizado SHM-CD, serie Fishmans 25 - Silver Anniversary", "extras": ["Obi", "Folleto de 6 páginas", "Inserto de 8 páginas"]}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- Slowdive - Souvlaki
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('Slowdive', 'Souvlaki', 76000, 'Nuevo', null, 'Rock', ARRAY['Shoegaze', 'Dream Pop'], 1993, 'Segundo álbum de Slowdive, de 1993, y uno de los discos que mejor definen el shoegaze y el dream pop, con "Alison", "Machine Gun" y "When the Sun Hits". Brian Eno participa en "Sing" y "Here She Comes". Reedición en vinilo de 2025.', ARRAY['/records/slowdive-souvlaki/1.jpg', '/records/slowdive-souvlaki/2.jpg', '/records/slowdive-souvlaki/3.jpg'], false, '2026-10-09', null, 1, false, false, '{"editionYear": 2025, "label": "Sony Music", "discogsUrl": "https://www.discogs.com/release/33601581-Slowdive-Souvlaki", "country": "Europa", "barcode": "198028860512"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;

-- The Flaming Lips - Yoshimi Battles the Pink Robots
insert into records (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values ('The Flaming Lips', 'Yoshimi Battles the Pink Robots', 70000, 'Nuevo', null, 'Rock', ARRAY['Experimental', 'Indie Rock', 'Synth-pop'], 2002, 'Álbum de 2002 de The Flaming Lips, un disco de rock psicodélico y sintetizadores con "Fight Test", "Do You Realize??" y la historia de Yoshimi contra los robots rosas. Reedición remasterizada en vinilo de Warner (2019), con remasterización de Chris Bellman.', ARRAY['/records/the-flaming-lips-yoshimi-battles-the-pink-robot/1.jpg', '/records/the-flaming-lips-yoshimi-battles-the-pink-robot/2.jpg', '/records/the-flaming-lips-yoshimi-battles-the-pink-robot/3.jpg', '/records/the-flaming-lips-yoshimi-battles-the-pink-robot/4.jpg'], false, '2026-10-09', null, 1, false, false, '{"editionYear": 2019, "label": "Warner Records", "country": "US y Europa", "barcode": "093624952176", "specialEdition": "Remasterizado por Chris Bellman"}'::jsonb)
on conflict (artist, album) do update set
  price = excluded.price, condition = excluded.condition, genre = excluded.genre, subgenres = excluded.subgenres,
  year = excluded.year, description = excluded.description, images = excluded.images, featured = excluded.featured,
  created_at = excluded.created_at, disc_count = excluded.disc_count, stock = excluded.stock, pre_order = excluded.pre_order,
  coming_soon = excluded.coming_soon, edition_details = excluded.edition_details;
