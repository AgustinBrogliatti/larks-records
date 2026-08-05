-- Larks Records — automatiza records al cambiar el estado de un pedido.
-- Correr una sola vez en el SQL Editor.
--
-- Hoy, marcar un pedido como confirmado/cancelado en el Table Editor es
-- solo para tu propio registro — no cambia nada en records, tenés que ir
-- a actualizar stock/reserved_until a mano por separado. Este trigger
-- conecta las dos cosas: al cambiar orders.status, actualiza solo los
-- discos de ESE pedido (via order_items) en records.
--
-- - confirmado: resta la cantidad vendida al stock de cada disco del
--   pedido y limpia reserved_until (ya se vendió, no es una reserva).
-- - cancelado: solo limpia reserved_until (libera el disco para que se
--   pueda comprar de nuevo). No toca stock — nunca se llegó a vender.
-- - pendiente: no dispara nada.
--
-- No hace falta security definer: esto corre cuando VOS editás orders
-- desde el Table Editor con tu propio login, que ya tiene acceso
-- completo de lectura/escritura a records — la clave pública (anon)
-- nunca puede tocar orders.status, así que nunca dispara esto.
--
-- Ojo: si marcás un pedido como confirmado, después lo volvés a
-- pendiente/cancelado, y después lo volvés a confirmar, el stock se
-- resta de nuevo la segunda vez (el trigger no sabe que ya se restó
-- antes). En el uso normal (marcás confirmado una sola vez cuando
-- llega la transferencia) esto no pasa.

create or replace function sync_records_on_order_status_change()
returns trigger
language plpgsql
as $$
begin
  if new.status = 'confirmado' then
    update records r
    set stock = greatest(r.stock - oi.quantity, 0),
        reserved_until = null
    from order_items oi
    where oi.order_id = new.id
      and oi.record_id = r.id;
  elsif new.status = 'cancelado' then
    update records r
    set reserved_until = null
    from order_items oi
    where oi.order_id = new.id
      and oi.record_id = r.id;
  end if;

  return new;
end;
$$;

drop trigger if exists orders_status_change on orders;

create trigger orders_status_change
after update of status on orders
for each row
when (new.status is distinct from old.status)
execute function sync_records_on_order_status_change();
