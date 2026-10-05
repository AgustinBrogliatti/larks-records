-- Larks Records -- fotos propias de Mellon Collie (box 4LP) y A Thousand Leaves.
-- Mellon Collie conserva la foto de contenido como 1 y suma 5 fotos; A Thousand Leaves
-- reemplaza el scan de tapa por 3 fotos propias. Nico - Desertshore: la contratapa pasa
-- a ser la 2da foto y el detalle del sticker queda ultimo.

update records
set images = ARRAY['/records/smashing-pumpkins-mellon-collie/1.jpg','/records/smashing-pumpkins-mellon-collie/2.jpg','/records/smashing-pumpkins-mellon-collie/3.jpg','/records/smashing-pumpkins-mellon-collie/4.jpg','/records/smashing-pumpkins-mellon-collie/5.jpg','/records/smashing-pumpkins-mellon-collie/6.jpg']
where artist = 'Smashing Pumpkins' and album = 'Mellon Collie And The Infinite Sadness';

update records
set images = ARRAY['/records/sonic-youth-a-thousand-leaves/1.jpg','/records/sonic-youth-a-thousand-leaves/2.jpg','/records/sonic-youth-a-thousand-leaves/3.jpg']
where artist = 'Sonic Youth' and album = 'A Thousand Leaves';
