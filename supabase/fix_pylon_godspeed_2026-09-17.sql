-- Larks Records -- 2 correcciones de edicion en discos ya existentes en el catalogo.
-- No afecta precio, stock, ni ningun otro disco.

-- 1) Pylon - Gyrate: era la reedicion simple 2020 (New West Records), en
-- realidad es la edicion limitada 2025 en vinilo splatter multicolor.
update records
set
  description = 'Reedición 2025 (New West Records) del álbum debut de Pylon, pieza clave del post-punk de Athens, Georgia, en vinilo splatter multicolor. Sellado de fábrica.',
  edition_details = '{"editionYear":2025,"label":"New West Records","discogsUrl":"https://www.discogs.com/release/35986843-Pylon-Gyrate","barcode":"607396598311","country":"US","vinylColor":"Multi-Color Splatter Vinyl","specialEdition":"Limited Edition, Reissue, Remasterizado"}'::jsonb
where artist = 'Pylon' and album = 'Gyrate';

-- 2) Godspeed You! Black Emperor - F♯ A♯ ∞: era la edicion 2018 "Road Sign",
-- en realidad es el repress "Train" (portada gatefold con locomotora).
update records
set
  description = 'Álbum debut de Godspeed You! Black Emperor, una sinfonía apocalíptica de post-rock instrumental construida en capas que crecen durante más de sesenta minutos. Repress canadiense edición "Train", con la imagen de la locomotora en la portada gatefold.',
  edition_details = '{"editionYear":1997,"label":"Constellation","discogsUrl":"https://www.discogs.com/release/1093854-Godspeed-You-Black-Emperor-F-A-","country":"Canadá","isGatefold":true,"specialEdition":"Repress edición \"Train\": portada gatefold con imagen de locomotora, etiquetas debossed, sticker \"original 1997 lp\" en el slipcover plástico. Incluye etching de locomotora, sobre con hoja de créditos, handbill de un show y una moneda aplastada por tren."}'::jsonb
where artist = 'Godspeed You! Black Emperor' and album = 'F♯ A♯ ∞';
