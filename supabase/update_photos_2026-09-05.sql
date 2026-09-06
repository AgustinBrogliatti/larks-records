-- Larks Records — actualizo SOLO las fotos de 9 discos que ya estaban en el
-- catálogo (Cocteau Twins, D'Angelo, Spiritualized, Can - Tago Mago,
-- Radiohead - Kid A, The Velvet Underground & Nico, Neu! '75, Coldplay -
-- Parachutes, Pulp - More.), con fotos reales del stock físico en vez de
-- las tapas de stock que tenían antes. A propósito NO toca precio, stock,
-- condición ni nada más — eso lo manejás vos en vivo desde el Table Editor.
-- Correr en el SQL Editor.

update records set images = ARRAY['/records/dangelo-voodoo/1.jpg','/records/dangelo-voodoo/2.jpg','/records/dangelo-voodoo/3.jpg']
where artist = 'D''Angelo' and album = 'Voodoo';

update records set images = ARRAY['/records/spiritualized-ladies-and-gentlemen/1.jpg','/records/spiritualized-ladies-and-gentlemen/2.jpg','/records/spiritualized-ladies-and-gentlemen/3.jpg']
where artist = 'Spiritualized' and album = 'Ladies And Gentlemen We Are Floating In Space';

update records set images = ARRAY['/records/can-tago-mago/1.jpg','/records/can-tago-mago/2.jpg','/records/can-tago-mago/3.jpg','/records/can-tago-mago/4.jpg']
where artist = 'Can' and album = 'Tago Mago';

update records set images = ARRAY['/records/radiohead-kid-a/1.jpg','/records/radiohead-kid-a/2.jpg','/records/radiohead-kid-a/3.jpg']
where artist = 'Radiohead' and album = 'Kid A';

update records set images = ARRAY['/records/velvet-underground-nico/1.jpg','/records/velvet-underground-nico/2.jpg','/records/velvet-underground-nico/3.jpg','/records/velvet-underground-nico/4.jpg','/records/velvet-underground-nico/5.jpg']
where artist = 'The Velvet Underground' and album = 'The Velvet Underground & Nico';

update records set images = ARRAY['/records/neu-75/1.jpg','/records/neu-75/2.jpg']
where artist = 'Neu!' and album = 'Neu! ''75';

update records set images = ARRAY['/records/cocteau-twins-heaven-or-las-vegas/1.jpg','/records/cocteau-twins-heaven-or-las-vegas/2.jpg','/records/cocteau-twins-heaven-or-las-vegas/3.jpg']
where artist = 'Cocteau Twins' and album = 'Heaven Or Las Vegas';

update records set images = ARRAY['/records/coldplay-parachutes/1.jpg','/records/coldplay-parachutes/2.jpg','/records/coldplay-parachutes/3.jpg','/records/coldplay-parachutes/4.jpg']
where artist = 'Coldplay' and album = 'Parachutes';

update records set images = ARRAY['/records/pulp-more/1.jpg','/records/pulp-more/2.jpg','/records/pulp-more/3.jpg','/records/pulp-more/4.jpg','/records/pulp-more/5.jpg']
where artist = 'Pulp' and album = 'More.';
