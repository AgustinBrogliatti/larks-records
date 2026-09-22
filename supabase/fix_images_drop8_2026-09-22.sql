-- Larks Records -- sumo una 2da foto a 7 discos ya existentes en el catalogo
-- (fotos nuevas cargadas sueltas en drop_8_septiembre). Solo toca images.

update records set images = ARRAY['/records/radiohead-the-bends/1.jpg', '/records/radiohead-the-bends/2.jpg'] where artist = 'Radiohead' and album = 'The Bends';
update records set images = ARRAY['/records/zappa-one-size/1.jpg', '/records/zappa-one-size/2.jpg'] where artist = 'Frank Zappa' and album = 'One Size Fits All';
update records set images = ARRAY['/records/stereolab-emperor-tomato-ketchup/1.jpg', '/records/stereolab-emperor-tomato-ketchup/2.jpg'] where artist = 'Stereolab' and album = 'Emperor Tomato Ketchup';
update records set images = ARRAY['/records/chemical-brothers-exit-planet-dust/1.jpg', '/records/chemical-brothers-exit-planet-dust/2.jpg'] where artist = 'The Chemical Brothers' and album = 'Exit Planet Dust';
update records set images = ARRAY['/records/pixies-bossanova/1.jpg', '/records/pixies-bossanova/2.jpg'] where artist = 'Pixies' and album = 'Bossanova';
update records set images = ARRAY['/records/miles-davis-doo-bop/1.jpg', '/records/miles-davis-doo-bop/2.jpg'] where artist = 'Miles Davis' and album = 'Doo-Bop';
update records set images = ARRAY['/records/king-crimson-discipline/1.jpg', '/records/king-crimson-discipline/2.jpg'] where artist = 'King Crimson' and album = 'Discipline';
