-- Larks Records -- fotos propias (frente, dorso, detalle codigo de barras) para
-- Aphex Twin - Richard D. James Album y DJ Shadow - Endtroducing.....

update records
set images = ARRAY[
  '/records/aphex-twin-richard-d-james-album/1.jpg',
  '/records/aphex-twin-richard-d-james-album/2.jpg',
  '/records/aphex-twin-richard-d-james-album/3.jpg'
]
where artist = 'Aphex Twin' and album = 'Richard D. James Album';

update records
set images = ARRAY[
  '/records/dj-shadow-endtroducing/1.jpg',
  '/records/dj-shadow-endtroducing/2.jpg',
  '/records/dj-shadow-endtroducing/3.jpg'
]
where artist = 'DJ Shadow' and album = 'Endtroducing.....';
