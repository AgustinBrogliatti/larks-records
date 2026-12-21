-- Michael Jackson - Invincible: foto real como primera imagen (las dos de catálogo pasan a 2 y 3)
update records
set images = ARRAY['/records/michael-jackson-invincible/1.jpg', '/records/michael-jackson-invincible/2.jpg', '/records/michael-jackson-invincible/3.jpg']
where artist = 'Michael Jackson' and album = 'Invincible';

-- Verificación: debe devolver 1 fila con 3 imágenes
select artist, album, array_length(images, 1) as fotos, images from records where artist = 'Michael Jackson' and album = 'Invincible';
