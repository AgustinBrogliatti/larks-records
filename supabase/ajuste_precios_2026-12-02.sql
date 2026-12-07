-- Larks Records -- ajuste de precios del 2/12/2026 (ganancia minima de $20.000 por disco).
-- Toca SOLO la columna price de 8 discos. No cambia stock, fotos, fichas ni ofertas.
-- Solo SUBE precios: si un disco ya esta en la web a un precio igual o mayor, no lo toca.
-- Correr en el SQL Editor de Supabase.

update records r
set price = v.nuevo
from (values
  ('Elliott Smith',             'XO',                               82000),
  ('Nick Cave & The Bad Seeds', 'The Boatman''s Call',              82000),
  ('Bauhaus',                   'Mask',                             82000),
  ('Slowdive',                  'Souvlaki',                         80000),
  ('Tricky',                    'Maxinquaye',                       85000),
  ('Neutral Milk Hotel',        'In the Aeroplane Over the Sea',    73000),
  ('DJ Shadow',                 'Endtroducing.....',                99000),
  ('Gorillaz',                  'Gorillaz',                         92000)
) as v(artist, album, nuevo)
where r.artist = v.artist
  and r.album = v.album
  and r.price < v.nuevo;

-- Verificacion: tienen que salir 8 filas con el precio nuevo.
select artist, album, price, original_price, stock
from records
where (artist, album) in (
  ('Elliott Smith', 'XO'),
  ('Nick Cave & The Bad Seeds', 'The Boatman''s Call'),
  ('Bauhaus', 'Mask'),
  ('Slowdive', 'Souvlaki'),
  ('Tricky', 'Maxinquaye'),
  ('Neutral Milk Hotel', 'In the Aeroplane Over the Sea'),
  ('DJ Shadow', 'Endtroducing.....'),
  ('Gorillaz', 'Gorillaz')
)
order by artist, album;
