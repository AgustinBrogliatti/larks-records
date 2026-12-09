-- Larks Records -- fotos nuevas del 9/12/2026 para discos que ya estaban en la web.
--  * Air - Moon Safari y Tricky - Maxinquaye: set de fotos completo renovado.
--  * Barcodes que habian salido borrosos, vueltos a sacar: Television, Jar of Flies, Boris Dronevil, This Heat.
-- Solo actualiza images; no toca precio ni stock. Correr en el SQL Editor.

update records set images = ARRAY['/records/air-moon-safari/1.jpg', '/records/air-moon-safari/2.jpg', '/records/air-moon-safari/3.jpg', '/records/air-moon-safari/4.jpg']
where artist = 'Air' and album = 'Moon Safari';

update records set images = ARRAY['/records/tricky-maxinquaye/1.jpg', '/records/tricky-maxinquaye/2.jpg', '/records/tricky-maxinquaye/3.jpg', '/records/tricky-maxinquaye/4.jpg']
where artist = 'Tricky' and album = 'Maxinquaye';

update records set images = ARRAY['/records/this-heat-health-and-efficiency/1.jpg', '/records/this-heat-health-and-efficiency/2.jpg', '/records/this-heat-health-and-efficiency/3.jpg', '/records/this-heat-health-and-efficiency/4.jpg', '/records/this-heat-health-and-efficiency/5.jpg']
where artist = 'This Heat' and album = 'Health & Efficiency';
