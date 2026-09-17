-- Larks Records -- actualizo Pylon - Gyrate a la edicion 2025 (New West Records)
-- en vinilo splatter multicolor, que es la que realmente tenemos.

update records
set
  description = 'Reedición 2025 (New West Records) del álbum debut de Pylon, pieza clave del post-punk de Athens, Georgia, en vinilo splatter multicolor. Sellado de fábrica.',
  edition_details = '{"editionYear":2025,"label":"New West Records","discogsUrl":"https://www.discogs.com/release/35986843-Pylon-Gyrate","barcode":"607396598311","country":"US","vinylColor":"Multi-Color Splatter Vinyl","specialEdition":"Limited Edition, Reissue, Remasterizado"}'::jsonb
where artist = 'Pylon' and album = 'Gyrate';
