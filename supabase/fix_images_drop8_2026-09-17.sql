-- Larks Records -- actualizo imagenes de 8 discos ya existentes en el catalogo
-- (fotos nuevas cargadas en drop_8_septiembre). Solo toca la columna images,
-- no afecta precio/condicion/edicion de ningun disco.

update records set images = ARRAY['/records/tortoise-tortoise/1.jpg', '/records/tortoise-tortoise/2.jpg', '/records/tortoise-tortoise/3.jpg'] where artist = 'Tortoise' and album = 'Tortoise';
update records set images = ARRAY['/records/pylon-gyrate/1.jpg', '/records/pylon-gyrate/2.jpg', '/records/pylon-gyrate/3.jpg'] where artist = 'Pylon' and album = 'Gyrate';
update records set images = ARRAY['/records/tricky-different-when-its-silent/1.jpg', '/records/tricky-different-when-its-silent/2.jpg', '/records/tricky-different-when-its-silent/3.jpg', '/records/tricky-different-when-its-silent/4.jpg'] where artist = 'Tricky' and album = 'Different When It''s Silent';
update records set images = ARRAY['/records/joy-division-unknown-pleasures/1.jpg', '/records/joy-division-unknown-pleasures/2.jpg'] where artist = 'Joy Division' and album = 'Unknown Pleasures';
update records set images = ARRAY['/records/godspeed-fa-infinity/1.jpg', '/records/godspeed-fa-infinity/2.jpg', '/records/godspeed-fa-infinity/3.jpg', '/records/godspeed-fa-infinity/4.jpg', '/records/godspeed-fa-infinity/5.jpg', '/records/godspeed-fa-infinity/6.jpg'] where artist = 'Godspeed You! Black Emperor' and album = 'F♯ A♯ ∞';
update records set images = ARRAY['/records/godspeed-yanqui-uxo/1.jpg', '/records/godspeed-yanqui-uxo/2.jpg', '/records/godspeed-yanqui-uxo/3.jpg'] where artist = 'Godspeed You! Black Emperor' and album = 'Yanqui U.X.O.';
update records set images = ARRAY['/records/gang-of-four-solid-gold/1.jpg', '/records/gang-of-four-solid-gold/2.jpg', '/records/gang-of-four-solid-gold/3.jpg', '/records/gang-of-four-solid-gold/4.jpg'] where artist = 'Gang Of Four' and album = 'Solid Gold';
update records set images = ARRAY['/records/interpol-turn-on-the-bright-lights/1.jpg', '/records/interpol-turn-on-the-bright-lights/2.jpg', '/records/interpol-turn-on-the-bright-lights/3.jpg'] where artist = 'Interpol' and album = 'Turn On The Bright Lights';
