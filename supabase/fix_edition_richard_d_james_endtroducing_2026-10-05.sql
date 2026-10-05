-- Larks Records -- edition_details segun las ediciones exactas de Discogs.

update records
set description = 'Tercer álbum de Richard D. James bajo el nombre Aphex Twin, que combina melodías delicadas con breakbeats distorsionados y programación extrema. Reedición oficial de Warp Records.',
    edition_details = '{"editionYear": 2020, "label": "Warp Records", "discogsUrl": "https://www.discogs.com/release/34627420-Aphex-Twin-Richard-D-James-Album", "country": "Europa", "barcode": "801061004316", "specialEdition": "Reedición oficial de Warp"}'::jsonb
where artist = 'Aphex Twin' and album = 'Richard D. James Album';

update records
set edition_details = '{"editionYear": 2024, "label": "Mo Wax / Island Records / [PIAS]", "discogsUrl": "https://www.discogs.com/release/33496853-DJ-Shadow-Endtroducing", "country": "Europa", "barcode": "5400863157159", "isGatefold": true, "specialEdition": "25th Anniversary Edition, masterizado a media velocidad en Abbey Road", "extras": ["Obi strip"]}'::jsonb
where artist = 'DJ Shadow' and album = 'Endtroducing.....';
