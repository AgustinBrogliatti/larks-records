-- Larks Records — permite recargar el catálogo con upsert en vez de truncate.
-- Correr una sola vez en el SQL Editor.
--
-- Hasta ahora, recargar el catálogo completo (después de corregir varios
-- discos en records.json) requería truncate table records + volver a pegar
-- seed.sql. Eso dejó de andar apenas orders/order_items empezaron a
-- referenciar records por FK (truncate no puede correr con una tabla
-- referenciada, y hacer CASCADE borraría el registro de ventas).
--
-- La solución: en vez de truncate + insert, seed.sql ahora hace upsert
-- (insert ... on conflict (artist, album) do update). Para eso hace falta
-- esta unique constraint — así Postgres sabe qué fila ya existe y la
-- actualiza en el lugar (conserva su id, y con eso las referencias desde
-- order_items) en vez de crear una fila nueva.
do $$
begin
  if not exists (
    select 1 from pg_constraint where conname = 'records_artist_album_key'
  ) then
    alter table records add constraint records_artist_album_key unique (artist, album);
  end if;
end $$;
