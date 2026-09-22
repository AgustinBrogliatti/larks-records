-- Larks Records — feature de ofertas: agrega la columna original_price y
-- pone a Radiohead - Kid A en oferta ($98.000 -> $96.500). No toca ningun
-- otro disco.

alter table records add column if not exists original_price numeric;

update records
set price = 96500, original_price = 98000
where artist = 'Radiohead' and album = 'Kid A';
