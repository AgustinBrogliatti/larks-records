-- Larks Records — borra order_items, record_costs y las vistas de ganancia.
-- PASO 2 de 2. DESTRUCTIVO: no se puede deshacer.
--
-- Correr SOLO después de migration_012 y de comprobar en Table Editor > orders
-- que cada pedido muestra sus discos en la columna "discos" (y que el chequeo
-- final de la 012 devolvió 0 filas).
--
-- Se pierde:
--   - order_items (los discos de cada pedido ya están en orders.items / discos)
--   - record_costs y order_items.unit_cost (costos por disco; el costo y la
--     ganancia se llevan en el Excel)
--   - las vistas sales_profit y sales_summary
--
-- Si querés conservar los costos, exportá record_costs a CSV desde el Table
-- Editor antes de correr esto.

drop view if exists sales_summary;
drop view if exists sales_profit;
drop table if exists order_items;
drop table if exists record_costs;
