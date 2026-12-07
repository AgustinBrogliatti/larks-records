-- Larks Records -- precios de la web al dia con el Excel (6/12/2026).
-- Toca SOLO la columna price. No cambia stock, fotos, fichas, preventas ni ofertas (original_price).
-- Reemplaza a ajuste_precios_2026-12-02.sql: incluye esos 8 discos y suma el resto de los que cambiaste en el Excel.
-- Se puede correr completo y repetir sin problema: solo actualiza los que todavia tienen un precio distinto.
-- Correr en el SQL Editor de Supabase.
--
-- NO incluidos a proposito (el Excel y la web hablan de ediciones o condiciones distintas):
--   Radiohead - Kid A (la web lo tiene en oferta: 96.500 con precio original 98.000)
--   Daft Punk - Homework (Nacional) (la web es la edicion nacional; el Excel es el importado)
--   Tool - Undertow (Usado) (la web es el usado; el Excel es el nuevo)

-- 1) SUBEN (21 discos)
update records r
set price = v.nuevo
from (values
  ('Bauhaus', 'Mask', 82000),  -- web 79000 -> 82000
  ('Can', 'Future Days', 84000),  -- web 76500 -> 84000
  ('DJ Shadow', 'Endtroducing.....', 99000),  -- web 96000 -> 99000
  ('Elliott Smith', 'XO', 82000),  -- web 80000 -> 82000
  ('Fela Kuti', 'Zombie', 85000),  -- web 80000 -> 85000
  ('Frank Zappa', 'Over-Nite Sensation', 82000),  -- web 78000 -> 82000
  ('Gorillaz', 'Gorillaz', 92000),  -- web 90000 -> 92000
  ('King Crimson', 'Red', 92000),  -- web 90000 -> 92000
  ('Massive Attack', 'Blue Lines', 80000),  -- web 74800 -> 80000
  ('Neutral Milk Hotel', 'In the Aeroplane Over the Sea', 73000),  -- web 70000 -> 73000
  ('Nick Cave & The Bad Seeds', 'The Boatman''s Call', 82000),  -- web 80000 -> 82000
  ('Portishead', 'Dummy', 88000),  -- web 80000 -> 88000
  ('Slowdive', 'Souvlaki', 80000),  -- web 76000 -> 80000
  ('Sonic Youth', 'Murray Street', 72000),  -- web 70000 -> 72000
  ('Stereolab', 'Dots And Loops', 98000),  -- web 96000 -> 98000
  ('Tame Impala', 'Currents', 86000),  -- web 85000 -> 86000
  ('The Velvet Underground', 'The Velvet Underground & Nico', 80000),  -- web 79000 -> 80000
  ('Tortoise', 'Tortoise', 82000),  -- web 81400 -> 82000
  ('Wire', 'Chairs Missing', 80000),  -- web 78500 -> 80000
  ('Yo La Tengo', 'And Then Nothing Turned Itself Inside-Out', 96000),  -- web 88000 -> 96000
  ('Yo La Tengo', 'I Can Hear the Heart Beating as One', 92000)   -- web 90000 -> 92000
) as v(artist, album, nuevo)
where r.artist = v.artist
  and r.album = v.album
  and r.price <> v.nuevo;

-- 2) BAJAN (10 discos). Si alguno no lo queres bajar, borra su linea.
update records r
set price = v.nuevo
from (values
  ('Boris', 'Pink', 94000),  -- web 102000 -> 94000
  ('Daft Punk', 'Discovery', 92000),  -- web 96000 -> 92000
  ('David Bowie', 'Station to Station', 80000),  -- web 84000 -> 80000
  ('Gang Of Four', 'Solid Gold', 75000),  -- web 78000 -> 75000
  ('Miles Davis', 'Kind Of Blue', 75000),  -- web 80000 -> 75000
  ('New Order', 'Substance', 90000),  -- web 92000 -> 90000
  ('Radiohead', 'The Bends', 85000),  -- web 86000 -> 85000
  ('Talking Heads', 'Talking Heads: 77', 65000),  -- web 66500 -> 65000
  ('The Gun Club', 'Fire of Love', 65000),  -- web 67000 -> 65000
  ('The Prodigy', 'The Fat of the Land', 95000)   -- web 98000 -> 95000
) as v(artist, album, nuevo)
where r.artist = v.artist
  and r.album = v.album
  and r.price <> v.nuevo;

-- Verificacion: tienen que salir 31 filas con el precio nuevo.
select artist, album, price, original_price, stock
from records
where (artist, album) in (
  ('Bauhaus', 'Mask'),
  ('Boris', 'Pink'),
  ('Can', 'Future Days'),
  ('DJ Shadow', 'Endtroducing.....'),
  ('Daft Punk', 'Discovery'),
  ('David Bowie', 'Station to Station'),
  ('Elliott Smith', 'XO'),
  ('Fela Kuti', 'Zombie'),
  ('Frank Zappa', 'Over-Nite Sensation'),
  ('Gang Of Four', 'Solid Gold'),
  ('Gorillaz', 'Gorillaz'),
  ('King Crimson', 'Red'),
  ('Massive Attack', 'Blue Lines'),
  ('Miles Davis', 'Kind Of Blue'),
  ('Neutral Milk Hotel', 'In the Aeroplane Over the Sea'),
  ('New Order', 'Substance'),
  ('Nick Cave & The Bad Seeds', 'The Boatman''s Call'),
  ('Portishead', 'Dummy'),
  ('Radiohead', 'The Bends'),
  ('Slowdive', 'Souvlaki'),
  ('Sonic Youth', 'Murray Street'),
  ('Stereolab', 'Dots And Loops'),
  ('Talking Heads', 'Talking Heads: 77'),
  ('Tame Impala', 'Currents'),
  ('The Gun Club', 'Fire of Love'),
  ('The Prodigy', 'The Fat of the Land'),
  ('The Velvet Underground', 'The Velvet Underground & Nico'),
  ('Tortoise', 'Tortoise'),
  ('Wire', 'Chairs Missing'),
  ('Yo La Tengo', 'And Then Nothing Turned Itself Inside-Out'),
  ('Yo La Tengo', 'I Can Hear the Heart Beating as One')
)
order by artist, album;
