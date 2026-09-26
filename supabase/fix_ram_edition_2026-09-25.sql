-- Larks Records -- corrijo edicion de Daft Punk - Random Access Memories, confirmada
-- con el barcode escaneado del disco fisico real. Era el repress 2022 US, no la
-- edicion original 2013 UK/Europe & US que se habia asumido.
--
-- El resto de los discos que el usuario pidio re-verificar (Funkadelic - Maggot
-- Brain, Stereolab - Cobra And Phases, Stereolab - Emperor Tomato Ketchup,
-- Smashing Pumpkins - Siamese Dream) ya coincidian con el barcode escaneado,
-- no necesitan cambios.

update records
set edition_details = '{"editionYear":2022,"label":"Columbia","discogsUrl":"https://www.discogs.com/release/23575493-Daft-Punk-Random-Access-Memories","country":"US","barcode":"888837168618","isGatefold":true,"specialEdition":"180 gramos, doble LP, repress"}'::jsonb
where artist = 'Daft Punk' and album = 'Random Access Memories';
