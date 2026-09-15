-- Larks Records — drop_9: sumo al catálogo como "próximo ingreso" los discos
-- que ya llegaron/están en camino de los pedidos de Amazon de esta semana:
-- Godspeed You! Black Emperor (F♯ A♯ ∞ y Yanqui U.X.O.), Gang Of Four -
-- Solid Gold e Interpol - Turn On The Bright Lights (nuevos en el catálogo),
-- más Tortoise - Tortoise (el debut, YA estaba en el catálogo vendido en
-- stock 0 — esto es una unidad nueva, se actualiza esa misma ficha en vez
-- de duplicarla). Correr en el SQL Editor. Es upsert (matchea por
-- artist+album): no duplica ni afecta a ningún otro disco de la tabla.

insert into records
  (artist, album, price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)
values
  ('Tortoise', 'Tortoise', 81400, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 1994, 'Álbum debut de Tortoise, uno de los discos fundacionales del post-rock instrumental de Chicago, con la mezcla de dub, jazz y minimalismo que la banda llevaría a su máxima expresión en discos posteriores.', ARRAY['/records/tortoise-tortoise/1.jpg'], false, '2026-09-14', null, 1, false, true, '{"editionYear":2012,"label":"Thrill Jockey","discogsUrl":"https://www.discogs.com/release/3719208-Tortoise-Tortoise","country":"US","barcode":"790377001310"}'::jsonb),
  ('Godspeed You! Black Emperor', 'F♯ A♯ ∞', 75000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 1997, 'Álbum debut de Godspeed You! Black Emperor, una sinfonía apocalíptica de post-rock instrumental construida en capas que crecen durante más de sesenta minutos. Reedición canadiense en 180 gramos, con las etiquetas en forma de cartel vial que caracterizan a esta prensación.', ARRAY['/records/godspeed-fa-infinity/1.jpg'], false, '2026-09-14', null, 1, false, true, '{"editionYear":2018,"label":"Constellation","discogsUrl":"https://www.discogs.com/release/11945675","country":"Canadá","barcode":"666561000318","specialEdition":"180 gramos, edición \"Road Sign\" (etiquetas con forma de cartel vial)"}'::jsonb),
  ('Godspeed You! Black Emperor', 'Yanqui U.X.O.', 84000, 'Nuevo', null, 'Rock', ARRAY['Post Rock'], 2002, 'Cuarto álbum de Godspeed You! Black Emperor, grabado por Steve Albini, con la crudeza política que caracteriza a la banda montada sobre crescendos instrumentales de más de quince minutos. Reedición canadiense doble en 180 gramos.', ARRAY['/records/godspeed-yanqui-uxo/1.jpg'], false, '2026-09-14', 2, 1, false, true, '{"editionYear":2018,"label":"Constellation","discogsUrl":"https://www.discogs.com/release/12247022","country":"Canadá","barcode":"666561002411","isGatefold":true,"specialEdition":"180 gramos"}'::jsonb),
  ('Gang Of Four', 'Solid Gold', 78000, 'Nuevo', null, 'Rock', ARRAY['New Wave','Post-Punk'], 1981, 'Segundo álbum de Gang Of Four, post-punk seco y funkeado con la guitarra cortante de Andy Gill como sello. Reedición remasterizada desde las cintas originales en Abbey Road.', ARRAY['/records/gang-of-four-solid-gold/1.jpg'], false, '2026-09-14', null, 1, false, true, '{"editionYear":2021,"label":"Matador","discogsUrl":"https://www.discogs.com/release/18341044","country":"US","barcode":"191401156615","specialEdition":"Remasterizado desde las cintas originales en Abbey Road"}'::jsonb),
  ('Interpol', 'Turn On The Bright Lights', 84000, 'Nuevo', null, 'Rock', ARRAY['Alternative Rock','Indie Rock'], 2002, 'Álbum debut de Interpol, post-punk revival neoyorquino con guitarras filosas y la voz grave de Paul Banks. Uno de los discos que definió el resurgimiento del indie rock a comienzos de los 2000.', ARRAY['/records/interpol-turn-on-the-bright-lights/1.jpg'], false, '2026-09-14', null, 1, false, true, '{"editionYear":2010,"label":"Matador","discogsUrl":"https://www.discogs.com/release/2569370","country":"US","barcode":"744861054504","specialEdition":"120 gramos, incluye código de descarga digital"}'::jsonb)
on conflict (artist, album) do update set
  images = excluded.images,
  description = excluded.description,
  stock = excluded.stock,
  coming_soon = excluded.coming_soon,
  disc_count = excluded.disc_count;
  -- OJO: a propósito NO actualizo price/condition/genre/subgenres/edition_details
  -- para Tortoise (ya existía) por si lo veniás ajustando manualmente en el Table
  -- Editor. Para los 4 discos nuevos esos campos igual se cargan bien porque
  -- son filas nuevas (el ON CONFLICT no aplica, hace un INSERT normal).

-- Costo real de cada unidad (factura Amazon, ver planilla de Excel — mismas
-- unidades ya cargadas ahí con Aldu/Stock).
insert into record_costs (record_id, cost)
select r.id, v.cost
from records r
join (values
  ('Tortoise', 'Tortoise', 61976),
  ('Godspeed You! Black Emperor', 'F♯ A♯ ∞', 51351),
  ('Godspeed You! Black Emperor', 'Yanqui U.X.O.', 63523),
  ('Gang Of Four', 'Solid Gold', 53994),
  ('Interpol', 'Turn On The Bright Lights', 63388)
) as v(artist, album, cost) on v.artist = r.artist and v.album = r.album
on conflict (record_id) do update set cost = excluded.cost, updated_at = now();
