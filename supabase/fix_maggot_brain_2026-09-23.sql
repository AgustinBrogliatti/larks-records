-- Larks Records -- Funkadelic - Maggot Brain: confirmo edicion real (barcode
-- escaneado) y lo marco como vendido (stock 0), ya se vendio.

update records
set
  stock = 0,
  edition_details = '{"editionYear":2026,"label":"Westbound Records / ORG Music","discogsUrl":"https://www.discogs.com/release/38381925-Funkadelic-Maggot-Brain","country":"Worldwide","barcode":"711574979813","vinylColor":"Armageddon Red (translúcido rojizo)","specialEdition":"Westbound Records Essential Reissue Series, remasterizado directo de la cinta original"}'::jsonb
where artist = 'Funkadelic' and album = 'Maggot Brain';
