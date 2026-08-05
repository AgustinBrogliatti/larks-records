-- Larks Records — agrega subgénero, cantidad de vinilos y grado de estado
-- a una tabla `records` que ya existe (no borra nada, solo suma columnas).
-- Correr una sola vez en el SQL Editor.

alter table records add column if not exists condition_grade text;
alter table records add column if not exists subgenres text[];
alter table records add column if not exists disc_count integer;
