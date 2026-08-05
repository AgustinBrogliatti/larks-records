-- Larks Records — limpieza de discos duplicados.
-- Correr en el SQL Editor ANTES de migration_005_upsert_catalog.sql.
--
-- Antes del upsert en seed.sql, correrlo varias veces (sin truncate)
-- duplicaba todo el catálogo en vez de actualizarlo. Esto borra los
-- duplicados, dejando en cada caso solo la fila con el id más bajo
-- (la primera que se cargó de cada artista+álbum).
--
-- Es seguro para el registro de ventas: order_items.record_id tiene
-- "on delete set null", así que si algún pedido ya guardado apuntaba a
-- una de las filas duplicadas que se borran, el pedido se conserva
-- igual (solo pierde el link directo a ese disco puntual).

-- Opcional: para ver antes qué se va a borrar, corré primero esto solo:
-- select artist, album, array_agg(id order by id) as ids
-- from records
-- group by artist, album
-- having count(*) > 1
-- order by artist, album;

delete from records a
using records b
where a.id > b.id
  and a.artist = b.artist
  and a.album = b.album;
