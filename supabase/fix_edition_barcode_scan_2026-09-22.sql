-- Larks Records -- corrijo datos de edicion de 3 discos ya existentes, verificados
-- escaneando el codigo de barras del disco fisico real (se habian cargado sin
-- tener el disco en mano). No toca precio, stock ni ningun otro campo.

update records
set edition_details = '{"editionYear":2025,"label":"XL Recordings","discogsUrl":"https://www.discogs.com/release/34838990-Radiohead-The-Bends","country":"Australia & Nueva Zelanda","barcode":"634904078010"}'::jsonb
where artist = 'Radiohead' and album = 'The Bends';

update records
set edition_details = '{"editionYear":2015,"label":"Matador","discogsUrl":"https://www.discogs.com/release/12684150-Interpol-Turn-On-The-Bright-Lights","country":"UK & US","barcode":"744861054504"}'::jsonb
where artist = 'Interpol' and album = 'Turn On The Bright Lights';

update records
set edition_details = '{"editionYear":2025,"label":"Warner Records / Plaza Independencia Música","discogsUrl":"https://www.discogs.com/release/34268299-Miles-Davis-Doo-Bop","country":"Argentina","barcode":"075992693813"}'::jsonb
where artist = 'Miles Davis' and album = 'Doo-Bop';
