-- Larks Records — corrijo datos de edición mal cargados en discos que ya
-- estaban en el catálogo (verificación pedida: Tago Mago, Transient, Pylon,
-- Can, Tortoise, De La Soul, Tool, The Bends, Sonic Youth, Zappa x2).
-- De esa lista, Can x2, De La Soul, Tool, Zappa x2 y Tortoise ya estaban
-- bien — no llevan UPDATE. Estos 4 sí tenían datos incorrectos o
-- incompletos. Correr en el SQL Editor.

-- Stereolab - Transient: el discogsUrl apuntaba a la edición de 2019
-- (3xLP "Expanded Edition"), pero la que vendemos es la de 2025 (2xLP
-- estándar) — mismo discCount que ya estaba (2), pero año/país/barcode
-- mal.
update records
set edition_details = edition_details
  || '{"editionYear":2025,"discogsUrl":"https://www.discogs.com/release/33267162-Stereolab-Transient-Random-Noise-Bursts-With-Announcements","country":"UK, Europe & US","barcode":"5056818800368"}'::jsonb
where artist = 'Stereolab' and album = 'Transient Random-Noise Bursts With Announcements';

-- Radiohead - The Bends: el link real de Discogs es una edición de 2022
-- (Worldwide), no de 2016 (EU) como decía la ficha. El barcode ya estaba bien.
update records
set edition_details = edition_details
  || '{"editionYear":2022,"country":"Worldwide"}'::jsonb
where artist = 'Radiohead' and album = 'The Bends';

-- Sonic Youth - Daydream Nation: el país real es US, no EU (año y barcode
-- ya estaban bien).
update records
set edition_details = edition_details
  || '{"country":"US"}'::jsonb
where artist = 'Sonic Youth' and album = 'Daydream Nation';

-- Pylon - Gyrate: le faltaba el país (dato incompleto, no un error).
update records
set edition_details = edition_details
  || '{"country":"UK, Europe & US"}'::jsonb
where artist = 'Pylon' and album = 'Gyrate';
