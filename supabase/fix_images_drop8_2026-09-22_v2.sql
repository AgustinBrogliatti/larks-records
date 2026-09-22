-- Larks Records -- corrijo: nos quedamos con 1 sola foto (la nueva) para estos 7 discos
-- se habian duplicado (vieja + nueva) en el fix anterior.

update records set images = ARRAY['/records/radiohead-the-bends/1.jpg'] where artist = 'Radiohead' and album = 'The Bends';
update records set images = ARRAY['/records/zappa-one-size/1.jpg'] where artist = 'Frank Zappa' and album = 'One Size Fits All';
update records set images = ARRAY['/records/stereolab-emperor-tomato-ketchup/1.jpg'] where artist = 'Stereolab' and album = 'Emperor Tomato Ketchup';
update records set images = ARRAY['/records/chemical-brothers-exit-planet-dust/1.jpg'] where artist = 'The Chemical Brothers' and album = 'Exit Planet Dust';
update records set images = ARRAY['/records/pixies-bossanova/1.jpg'] where artist = 'Pixies' and album = 'Bossanova';
update records set images = ARRAY['/records/miles-davis-doo-bop/1.jpg'] where artist = 'Miles Davis' and album = 'Doo-Bop';
update records set images = ARRAY['/records/king-crimson-discipline/1.jpg'] where artist = 'King Crimson' and album = 'Discipline';
