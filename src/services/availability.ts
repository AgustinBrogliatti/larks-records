import { getRecordsByIds } from '@/services/recordsService'
import { isReserved, isSoldOut } from '@/types/record'
import type { VinylRecord } from '@/types/record'

interface CartItemLike {
  record: VinylRecord
}

// Chequea contra Supabase el estado actual de los discos del carrito, sin
// reservar nada. Devuelve los ids que ya no están disponibles (vendidos,
// reservados por otra persona, o borrados del catálogo).
export async function findUnavailableRecordIds(items: CartItemLike[]): Promise<Set<number>> {
  const ids = items.map((item) => item.record.id)
  const freshRecords = await getRecordsByIds(ids)
  const freshById = new Map(freshRecords.map((record) => [record.id, record]))
  const unavailable = new Set<number>()
  for (const item of items) {
    const fresh = freshById.get(item.record.id)
    if (!fresh || isSoldOut(fresh) || isReserved(fresh)) {
      unavailable.add(item.record.id)
    }
  }
  return unavailable
}

export function buildUnavailableMessage(names: string[], cartStillHasItems: boolean): string {
  const list = names.join(', ')
  return cartStillHasItems
    ? `Se reservaron o vendieron mientras completabas el pedido: ${list}. Los sacamos de tu carrito — revisá el resto antes de continuar.`
    : `Se reservaron o vendieron mientras completabas el pedido: ${list}. Volvé al catálogo para ver los discos disponibles.`
}
