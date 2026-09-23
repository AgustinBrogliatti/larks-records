-- Larks Records -- correcciones de edicion confirmadas por el usuario.
-- Doo-Bop ya estaba correcto (Argentina, Plaza Independencia), no se toca.

-- Stereolab - Emperor Tomato Ketchup: pais confirmado EU, sumo barcode real.
update records
set edition_details = '{"editionYear":2025,"label":"Duophonic Ultra High Frequency Disks / Warp Records","discogsUrl":"https://www.discogs.com/release/33267690","country":"EU","barcode":"5056818800382","specialEdition":"Remasterizado"}'::jsonb
where artist = 'Stereolab' and album = 'Emperor Tomato Ketchup';

-- Radiohead - The Bends: aclaro que esta fabricado en Republica Checa.
update records
set edition_details = '{"editionYear":2025,"label":"XL Recordings","discogsUrl":"https://www.discogs.com/release/34838990-Radiohead-The-Bends","country":"Australia & Nueva Zelanda","barcode":"634904078010","specialEdition":"Fabricado en República Checa"}'::jsonb
where artist = 'Radiohead' and album = 'The Bends';

-- Pixies - Bossanova: aclaro que esta fabricado en Republica Checa.
update records
set edition_details = '{"editionYear":2008,"label":"4AD","discogsUrl":"https://www.discogs.com/release/1899480-Pixies-Bossanova","country":"UK","barcode":"652637001013","specialEdition":"180 gramos, fabricado en República Checa"}'::jsonb
where artist = 'Pixies' and album = 'Bossanova';
