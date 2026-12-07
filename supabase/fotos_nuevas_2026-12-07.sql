-- Larks Records -- fotos nuevas (fondo alfombra, centradas) del 7/12/2026 para discos que ya estaban en la web.
-- Solo actualiza images; no toca precio ni stock. Correr en el SQL Editor.

update records set images = ARRAY['/records/king-crimson-red/1.jpg', '/records/king-crimson-red/2.jpg', '/records/king-crimson-red/3.jpg']
where artist = 'King Crimson' and album = 'Red';

update records set images = ARRAY['/records/brian-eno-another-green-world/1.jpg', '/records/brian-eno-another-green-world/2.jpg', '/records/brian-eno-another-green-world/3.jpg', '/records/brian-eno-another-green-world/4.jpg']
where artist = 'Brian Eno' and album = 'Another Green World';

update records set images = ARRAY['/records/the-prodigy-the-fat-of-the-land/1.jpg', '/records/the-prodigy-the-fat-of-the-land/2.jpg', '/records/the-prodigy-the-fat-of-the-land/3.jpg']
where artist = 'The Prodigy' and album = 'The Fat of the Land';

update records set images = ARRAY['/records/cocteau-twins-four-calendar-cafe/1.jpg', '/records/cocteau-twins-four-calendar-cafe/2.jpg', '/records/cocteau-twins-four-calendar-cafe/3.jpg', '/records/cocteau-twins-four-calendar-cafe/4.jpg']
where artist = 'Cocteau Twins' and album = 'Four Calendar Café';

update records set images = ARRAY['/records/bauhaus-mask/1.jpg', '/records/bauhaus-mask/2.jpg', '/records/bauhaus-mask/3.jpg']
where artist = 'Bauhaus' and album = 'Mask';

