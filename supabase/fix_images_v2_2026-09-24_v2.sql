-- Larks Records -- reemplazo TOTAL de fotos (V2) en 8 discos ya existentes.
-- Las fotos viejas quedan eliminadas del array, solo las de V2 (definitivas).

update records set images = ARRAY['/records/stereolab-transient-random-noise/1.jpg', '/records/stereolab-transient-random-noise/2.jpg', '/records/stereolab-transient-random-noise/3.jpg'] where artist = 'Stereolab' and album = 'Transient Random-Noise Bursts With Announcements';
update records set images = ARRAY['/records/funkadelik-maggot-brain/1.jpg', '/records/funkadelik-maggot-brain/2.jpg', '/records/funkadelik-maggot-brain/3.jpg'] where artist = 'Funkadelic' and album = 'Maggot Brain';
update records set images = ARRAY['/records/seefeel-quique/1.jpg'] where artist = 'Seefeel' and album = 'Quique';
update records set images = ARRAY['/records/stereolab-cobra-and-phases/1.jpg', '/records/stereolab-cobra-and-phases/2.jpg', '/records/stereolab-cobra-and-phases/3.jpg'] where artist = 'Stereolab' and album = 'Cobra And Phases Group Play Voltage In The Milky Night';
update records set images = ARRAY['/records/stereolab-emperor-tomato-ketchup/1.jpg', '/records/stereolab-emperor-tomato-ketchup/2.jpg', '/records/stereolab-emperor-tomato-ketchup/3.jpg'] where artist = 'Stereolab' and album = 'Emperor Tomato Ketchup';
update records set images = ARRAY['/records/daft-punk-random-access-memories/1.jpg'] where artist = 'Daft Punk' and album = 'Random Access Memories';
update records set images = ARRAY['/records/morphine-cure-for-pain/1.jpg', '/records/morphine-cure-for-pain/2.jpg', '/records/morphine-cure-for-pain/3.jpg', '/records/morphine-cure-for-pain/4.jpg'] where artist = 'Morphine' and album = 'Cure for Pain';
update records set images = ARRAY['/records/smashing-pumpkins-siamese-dream/1.jpg', '/records/smashing-pumpkins-siamese-dream/2.jpg', '/records/smashing-pumpkins-siamese-dream/3.jpg', '/records/smashing-pumpkins-siamese-dream/4.jpg'] where artist = 'Smashing Pumpkins' and album = 'Siamese Dream';
