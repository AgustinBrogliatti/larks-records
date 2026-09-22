-- Larks Records -- Massive Attack - Mezzanine: reemplazo total de fotos (4 nuevas).
-- D'Angelo - Voodoo tambien se actualizo (1ra y 2da foto), pero como las rutas
-- de archivo no cambiaron, no hace falta tocar la base de datos para ese.

update records
set images = ARRAY['/records/massive-attack-mezzanine/1.jpg','/records/massive-attack-mezzanine/2.jpg','/records/massive-attack-mezzanine/3.jpg','/records/massive-attack-mezzanine/4.jpg']
where artist = 'Massive Attack' and album = 'Mezzanine';
