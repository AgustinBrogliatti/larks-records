-- Larks Records -- corrijo la ficha de The Velvet Underground & Nico.
-- La edicion cargada era Vinyl Lovers 2008 (con bonus track "Chelsea Girls"), pero el disco que tenemos es el de Verve Records
-- (cat. 823 290-1, codigo 042282329011, Discogs 1999562) y NO trae "Chelsea Girls". Se corrige descripcion y edition_details.
-- Toca SOLO esos dos campos: no cambia precio, stock ni fotos. Correr en el SQL Editor.

update records
set description = 'Disco debut de la Velvet Underground junto a Nico, producido por Andy Warhol, pieza fundacional del rock experimental y el art rock. Esta edición reproduce la icónica tapa de la banana despegable, 180 gramos con funda gatefold.',
    edition_details = '{"editionYear":2008,"label":"Verve Records","discogsUrl":"https://www.discogs.com/release/1999562-The-Velvet-Underground-Nico-3-The-Velvet-Underground-Nico","country":"US","barcode":"042282329011","isGatefold":true,"specialEdition":"Reedición, remasterizado, 180 gramos, tapa con banana despegable de Andy Warhol"}'::jsonb
where artist = 'The Velvet Underground' and album = 'The Velvet Underground & Nico';
