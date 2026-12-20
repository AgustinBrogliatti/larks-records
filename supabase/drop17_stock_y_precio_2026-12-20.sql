-- Larks Records -- Ajustes del 20/12/2026: stock de lo que llego y precio de Mellon Collie.
-- Se puede correr completo y repetir sin problema (setea valores fijos, no suma ni resta).

-- Llegaron y estaban en 0 en la web
update records set stock = 2 where artist = 'Stereolab' and album = 'Emperor Tomato Ketchup';
update records set stock = 2 where artist = 'Stereolab' and album = 'Transient Random-Noise Bursts With Announcements';
update records set stock = 1 where artist = 'Can' and album = 'Tago Mago';

-- Mellon Collie: el precio real es 260.000 (la web decia 240.000)
update records set price = 260000 where artist = 'Smashing Pumpkins' and album = 'Mellon Collie And The Infinite Sadness';

-- Verificacion: tiene que devolver 4 filas con stock 2, 2, 1 y precio 260000
select artist, album, stock, price from records
where (artist = 'Stereolab' and album in ('Emperor Tomato Ketchup', 'Transient Random-Noise Bursts With Announcements'))
   or (artist = 'Can' and album = 'Tago Mago')
   or (artist = 'Smashing Pumpkins' and album = 'Mellon Collie And The Infinite Sadness');
