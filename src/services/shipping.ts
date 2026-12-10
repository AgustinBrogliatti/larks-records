import type { VinylRecord } from '@/types/record'

/**
 * Cuánto "pesa" (en discos físicos, no gramos) cada unidad del carrito.
 * Un disco simple cuenta 1; un doble/triple cuenta lo que diga discCount.
 */
function discWeight(record: VinylRecord): number {
  return record.discCount && record.discCount > 1 ? record.discCount : 1
}

/**
 * Total de discos físicos en el carrito (sumando cantidad × discCount de cada ítem).
 * Es la base de la tarifa de envío: Correo Argentino cobra por peso, y el peso
 * real (pesado con packaging) escala en pasos de ~200g por disco:
 *   1 disco ≈ 800g   2 discos ≈ 1000g   3 discos ≈ 1000g   4 discos ≈ 1200g+
 * Hasta 3 discos el paquete entra en el tramo liviano de Correo Argentino;
 * de 4 en adelante pasa al tramo siguiente. El caso límite de "1 simple +
 * 1 doble" pesó entre 900g y 1008g según si el doble es gatefold o no —
 * decisión: para ese caso (3 discos) redondeamos siempre para abajo, al
 * tramo liviano, en vez de arriesgarnos a cobrar de más. Ver
 * getCartWeightGrams() para el peso exacto que se manda a cotizar.
 */
export function getCartTotalDiscs(items: { record: VinylRecord; quantity: number }[]): number {
  return items.reduce((sum, item) => sum + discWeight(item.record) * item.quantity, 0)
}

export type ShippingWeightTier = 'light' | 'heavy'

// A partir de 4 discos el paquete pasa al tramo de envío más caro.
const HEAVY_TIER_THRESHOLD = 4

export function getShippingWeightTier(items: { record: VinylRecord; quantity: number }[]): ShippingWeightTier {
  return getCartTotalDiscs(items) >= HEAVY_TIER_THRESHOLD ? 'heavy' : 'light'
}

/**
 * Peso del paquete en gramos, para cotizar el envío con Correo Argentino:
 * 1 disco 800g, 2 o 3 discos 1000g (el caso de 3 se redondea al tramo liviano,
 * ver arriba) y desde 4 discos +200g por cada uno (4 = 1200g, 5 = 1400g...).
 */
export function getCartWeightGrams(items: { record: VinylRecord; quantity: number }[]): number {
  return getWeightGramsForDiscs(getCartTotalDiscs(items))
}

/** Peso del paquete para una cantidad de discos físicos (ver getCartWeightGrams). */
export function getWeightGramsForDiscs(discs: number): number {
  if (discs <= 1) return 800
  if (discs <= 3) return 1000
  return 400 + 200 * discs
}

/** Tarifa fija de respaldo (src/config/store.ts) cuando Correo no cotiza: tramo liviano hasta 1 kg. */
export function isHeavyWeight(weightGrams: number): boolean {
  return weightGrams > 1000
}
