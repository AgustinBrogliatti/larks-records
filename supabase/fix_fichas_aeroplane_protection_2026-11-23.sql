-- Larks Records -- correccion de fichas (edition_details) de Neutral Milk Hotel - In the Aeroplane Over the Sea y Massive Attack - Protection.
-- Datos segun los links de Discogs que paso Agustin (15987546 y 9438479). Toca SOLO edition_details: no cambia precio, stock, fotos ni descripcion.
-- Correr en el SQL Editor.

update records
set edition_details = '{"label":"Merge Records","country":"US y Europa","barcode":"673855013619","editionYear":2020,"discogsUrl":"https://www.discogs.com/release/15987546-Neutral-Milk-Hotel-In-The-Aeroplane-Over-The-Sea","isGatefold":true,"specialEdition":"Reedición","extras":["Código de descarga"]}'::jsonb
where artist = 'Neutral Milk Hotel' and album = 'In the Aeroplane Over the Sea';

update records
set edition_details = '{"editionYear":2016,"label":"Circa / Wild Bunch Records","barcode":"602557009620","discogsUrl":"https://www.discogs.com/release/9438479-Massive-Attack-Protection","country":"EU","specialEdition":"Reedición, 180 gramos"}'::jsonb
where artist = 'Massive Attack' and album = 'Protection';
