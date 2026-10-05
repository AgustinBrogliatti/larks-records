-- Larks Records -- corrijo/completo edition_details y links de Discogs de discos en pre-order (2026-10-05)

update records set edition_details = '{"editionYear": 2013, "label": "Zappa Records", "discogsUrl": "https://www.discogs.com/release/4657419-Frank-Zappa-Over-Nite-Sensation", "country": "Europa", "barcode": "824302385012", "isGatefold": true, "specialEdition": "180 gramos, remasterizado", "extras": ["Póster desplegable de 24x12\""]}'::jsonb
where artist = 'Frank Zappa' and album = 'Over-Nite Sensation';

update records set edition_details = '{"editionYear": 2015, "label": "Parlophone", "discogsUrl": "https://www.discogs.com/release/6880569-Gorillaz-Gorillaz", "country": "Europa", "barcode": "724353113810", "isGatefold": true}'::jsonb
where artist = 'Gorillaz' and album = 'Gorillaz';

update records set edition_details = '{"editionYear": 2025, "label": "Mute / Columbia", "discogsUrl": "https://www.discogs.com/release/33600936-Depeche-Mode-Music-For-The-Masses", "country": "US", "barcode": "198028411219", "isGatefold": true, "specialEdition": "Remasterizado, tapa con barniz sectorizado en relieve"}'::jsonb
where artist = 'Depeche Mode' and album = 'Music For The Masses';

update records set edition_details = '{"editionYear": 2023, "label": "Domino", "discogsUrl": "https://www.discogs.com/release/29609599-Robert-Wyatt-Rock-Bottom", "country": "Europa", "barcode": "801390020018", "specialEdition": "Reedición con funda interna impresa con letras y créditos, incluye código de descarga"}'::jsonb
where artist = 'Robert Wyatt' and album = 'Rock Bottom';

update records set edition_details = '{"editionYear": 2022, "label": "Polyvinyl Record Company", "vinylColor": "Azul humo", "discogsUrl": "https://www.discogs.com/release/22670018-American-Football-American-Football", "country": "US", "barcode": "644110002518"}'::jsonb
where artist = 'American Football' and album = 'American Football';

update records set edition_details = '{"editionYear": 2021, "label": "Matador", "discogsUrl": "https://www.discogs.com/release/22071433-Gang-Of-Four-Entertainment", "country": "US", "barcode": "191401174213", "specialEdition": "Remasterizado desde las cintas originales por Frank Arkwright en Abbey Road, con supervisión de Jon King"}'::jsonb
where artist = 'Gang of Four' and album = 'Entertainment!';

update records set edition_details = '{"editionYear": 2016, "label": "DGC / UMe", "discogsUrl": "https://www.discogs.com/release/8169651-Sonic-Youth-Washing-Machine", "country": "US", "barcode": "602547431073", "isGatefold": true, "specialEdition": "150 gramos, remasterizado, incluye código de descarga"}'::jsonb
where artist = 'Sonic Youth' and album = 'Washing Machine';

update records set edition_details = '{"editionYear": 2026, "label": "Kong", "discogsUrl": "https://www.discogs.com/release/36520261-Gorillaz-%E0%A4%AA%E0%A4%B0%E0%A4%B5%E0%A4%A4-The-Mountain", "country": "Mundial", "vinylColor": "Negro (bio vinilo)", "isGatefold": true, "barcode": "199538688146", "specialEdition": "Título principal en hindi, tapa lenticular, fundas internas impresas e inserto de 12\""}'::jsonb
where artist = 'Gorillaz' and album = 'The Mountain';

update records set edition_details = '{"editionYear": 2004, "label": "4AD", "discogsUrl": "https://www.discogs.com/release/2109418-Pixies-Surfer-Rosa", "country": "UK", "barcode": "652637080315", "specialEdition": "180 gramos, con arte original y funda interna impresa"}'::jsonb
where artist = 'Pixies' and album = 'Surfer Rosa';

update records set edition_details = '{"editionYear": 2026, "label": "Legacy / Columbia", "discogsUrl": "https://www.discogs.com/release/36349684-Alice-In-Chains-Alice-In-Chains", "country": "Europa", "vinylColor": "Amarillo fluorescente", "isGatefold": true, "barcode": "198028486910", "specialEdition": "30° aniversario, edición limitada"}'::jsonb
where artist = 'Alice In Chains' and album = 'Alice In Chains';
