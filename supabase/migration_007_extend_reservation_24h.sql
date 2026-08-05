-- Larks Records — extiende la reserva temporal de 2hs a 24hs.
-- Correr una sola vez en el SQL Editor.
--
-- 2hs resultaba corto para una transferencia bancaria real (bancos,
-- horarios, gente que no está frente a la compu en el momento). 24hs le
-- da al comprador tiempo real para pagar sin perder la reserva por una
-- demora normal.
--
-- Mismo reserve_records() de siempre, solo cambia el intervalo.

create or replace function reserve_records(p_record_ids bigint[])
returns table(record_id bigint, reserved boolean)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_unavailable_count integer;
begin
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
  set reserved_until = now() + interval '24 hours'
  where id = any(p_record_ids);

  return query
  select r.id, true
  from records r
  where r.id = any(p_record_ids);
end;
$$;
