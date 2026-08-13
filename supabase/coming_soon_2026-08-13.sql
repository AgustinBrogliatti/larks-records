-- Larks Records — paso a "próximo ingreso" 4 discos: Tortoise - TNT, Can - Future
-- Days, Miles Davis - Kind Of Blue y Miles Davis - In A Silent Way. Los primeros 3
-- estaban como "a pedido"; ya los conseguimos, ahora se reservan por WhatsApp en
-- vez de encargarse. Correr DESPUÉS de migration_010_coming_soon.sql.

update records
set pre_order = false, coming_soon = true
where (artist, album) in (
  ('Tortoise', 'TNT'),
  ('Miles Davis', 'Kind Of Blue'),
  ('Miles Davis', 'In A Silent Way')
);

update records
set coming_soon = true
where artist = 'Can' and album = 'Future Days';
