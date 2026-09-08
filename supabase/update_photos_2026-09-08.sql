-- Larks Records — actualizo SOLO las fotos de 5 discos que ya estaban en el
-- catálogo (Portishead - Dummy, Massive Attack - Protection, The Chemical
-- Brothers - Surrender, Cocteau Twins - Heaven Or Las Vegas, Daft Punk -
-- Homework), con fotos reales del stock físico. A propósito NO toca precio,
-- stock, condición ni nada más — eso lo manejás vos en vivo desde el Table
-- Editor. Correr en el SQL Editor.

update records set images = ARRAY['/records/portishead-dummy/1.jpg','/records/portishead-dummy/2.jpg','/records/portishead-dummy/3.jpg','/records/portishead-dummy/4.jpg']
where artist = 'Portishead' and album = 'Dummy';

update records set images = ARRAY['/records/massive-attack-protection/1.jpg','/records/massive-attack-protection/2.jpg','/records/massive-attack-protection/3.jpg']
where artist = 'Massive Attack' and album = 'Protection';

update records set images = ARRAY['/records/chemical-brothers-surrender/1.jpg','/records/chemical-brothers-surrender/2.jpg','/records/chemical-brothers-surrender/3.jpg','/records/chemical-brothers-surrender/4.jpg','/records/chemical-brothers-surrender/5.jpg']
where artist = 'The Chemical Brothers' and album = 'Surrender';

update records set images = ARRAY['/records/cocteau-twins-heaven-or-las-vegas/1.jpg','/records/cocteau-twins-heaven-or-las-vegas/2.jpg','/records/cocteau-twins-heaven-or-las-vegas/3.jpg','/records/cocteau-twins-heaven-or-las-vegas/4.jpg','/records/cocteau-twins-heaven-or-las-vegas/5.jpg']
where artist = 'Cocteau Twins' and album = 'Heaven Or Las Vegas';

update records set images = ARRAY['/records/daft-punk-homework/1.jpg','/records/daft-punk-homework/2.jpg','/records/daft-punk-homework/3.jpg']
where artist = 'Daft Punk' and album = 'Homework';
