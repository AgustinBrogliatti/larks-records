-- Larks Records — reserva temporal de 2hs al finalizar la compra.
-- Correr una sola vez en el SQL Editor.

alter table records add column if not exists reserved_until timestamptz;

-- Función segura: la web (con la clave pública, que solo puede LEER la tabla)
-- llama a esta función para reservar TODOS los discos de un pedido a la vez.
-- Corre con permisos elevados (security definer) pero solo puede hacer esta
-- única cosa puntual — no le da a la web acceso de escritura general a la tabla.
--
-- Es todo o nada: si CUALQUIERA de los discos pedidos ya no está disponible
-- (vendido o reservado por otra persona), no reserva NINGUNO — así nunca
-- queda una reserva "a medias" de un pedido con varios discos. El resultado
-- indica, para cada id pedido, si quedó reservado.
create or replace function reserve_records(p_record_ids bigint[])
returns table(record_id bigint, reserved boolean)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_unavailable_count integer;
begin
  -- Bloquea las filas pedidas para que dos compradores no puedan evaluar
  -- disponibilidad al mismo tiempo y reservar ambos.
  perform 1 from records where id = any(p_record_ids) for update;

  select count(*) into v_unavailable_count
  from records
  where id = any(p_record_ids)
    and not (stock > 0 and (reserved_until is null or reserved_until < now()));

  if v_unavailable_count > 0 then
    return query
    select r.id, (r.stock > 0 and (r.reserved_until is null or r.reserved_until < now()))
    from records r
    where r.id = any(p_record_ids);
    return;
  end if;

  update records
  set reserved_until = now() + interval '2 hours'
  where id = any(p_record_ids);

  return query
  select r.id, true
  from records r
  where r.id = any(p_record_ids);
end;
$$;

grant execute on function reserve_records(bigint[]) to anon;

-- Para liberar una reserva a mano (si confirmás la venta antes de las 2hs y
-- querés marcar vendido, o si querés cancelar la reserva), simplemente
-- editá el disco en el Table Editor y vaciá el campo reserved_until —
-- no hace falta ninguna función especial para eso, ya tenés acceso de
-- escritura completo ahí con tu propio login.
