-- Larks Records -- The Cure, Seventeen Seconds (pre-order, id 220): la foto nunca se
-- subio al sitio, la base apuntaba a /records/the-cure-seventeen-seconds/2.jpg que no
-- existe. Convertida y subida como 1.jpg, corrijo la referencia.

update records
set images = ARRAY['/records/the-cure-seventeen-seconds/1.jpg']
where id = 220 and artist = 'The Cure' and album = 'Seventeen Seconds';
