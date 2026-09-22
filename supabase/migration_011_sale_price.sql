-- Larks Records — agrega ofertas: precio de lista opcional (original_price).
-- Cuando esta definido y es mayor a price, el disco esta en oferta y se
-- muestra el precio tachado en el catalogo/detalle, ademas de poder
-- filtrarse por "En oferta".

alter table records add column if not exists original_price numeric;
