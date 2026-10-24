export type RecordCondition = 'Nuevo' | 'Usado'

// Todos los campos son opcionales a propósito: cada disco muestra solo los
// datos de edición que realmente tiene (ver RecordDetailView).
export interface EditionDetails {
  editionYear?: number
  label?: string
  // País de prensado/edición de esta edición puntual (no necesariamente el país de origen de la banda).
  country?: string
  vinylColor?: string
  isGatefold?: boolean
  specialEdition?: string
  barcode?: string
  discogsUrl?: string
  extras?: string[]
}

export interface VinylRecord {
  id: number
  artist: string
  album: string
  price: number
  // Precio de lista antes de la oferta. Si está definido y es mayor a price, el disco
  // está en oferta: se muestra tachado junto al precio actual.
  originalPrice?: number
  condition: RecordCondition
  // Grado de estado para usados (escala estándar de vinilos): M, NM, EX, VG+, VG, G+, G, P.
  // Solo tiene sentido cuando condition es "Usado".
  conditionGrade?: string
  genre: string
  // Estilos más específicos dentro del género (ej. "Post Punk", "Krautrock"). Opcional.
  subgenres?: string[]
  year: number
  description: string
  images: string[]
  featured?: boolean
  createdAt?: string
  editionDetails?: EditionDetails
  // Cantidad de vinilos que trae la edición. Sin definir o 1 = simple (no se muestra nada en la UI).
  discCount?: number
  // Cantidad disponible. Si no se especifica, se asume 1 (la mayoría son piezas únicas). 0 = vendido.
  stock?: number
  // true = disco "a pedido": no hay stock físico, se consulta disponibilidad y se reserva con seña.
  preOrder?: boolean
  // true = "próximo ingreso": ya lo conseguimos y está en camino, pero todavía no se puede
  // comprar directo — se reserva por WhatsApp, igual que "a pedido" pero sin tener que encargarlo.
  comingSoon?: boolean
  // Reserva temporal (24hs) mientras se confirma un pago. Se pone al finalizar una compra.
  reservedUntil?: string
  // true = ya trae la descripción y los datos de edición. El listado del catálogo los omite
  // para cargar más rápido; el detalle del disco los pide aparte (ver loadRecordDetail).
  detailLoaded?: boolean
}

export function getStock(record: VinylRecord): number {
  return record.stock ?? 1
}

export function isSoldOut(record: VinylRecord): boolean {
  return getStock(record) === 0
}

export function isOnSale(record: VinylRecord): boolean {
  return !!record.originalPrice && record.originalPrice > record.price
}

export function isReserved(record: VinylRecord): boolean {
  if (!record.reservedUntil) return false
  return new Date(record.reservedUntil).getTime() > Date.now()
}

export function getGenreLabel(record: VinylRecord): string {
  return record.genre
}

// El subgénero es más específico y útil para quien busca ("Trip Hop" en vez de
// "Electrónica"), así que se prioriza sobre el género cuando existe.
export function getDisplayGenre(record: VinylRecord): string {
  return record.subgenres?.[0] ?? record.genre
}

// Pieza única a punto de agotarse. No aplica a "a pedido" ni "próximo ingreso":
// ahí el stock no representa una unidad física ya disponible en el local.
export function isLastUnit(record: VinylRecord): boolean {
  return !record.preOrder && !record.comingSoon && getStock(record) === 1 && !isSoldOut(record)
}

// undefined cuando es simple (1 vinilo o sin definir): no hay nada que destacar en la UI.
export function getFormatLabel(record: VinylRecord): string | undefined {
  if (!record.discCount || record.discCount <= 1) return undefined
  if (record.discCount === 2) return 'Doble'
  if (record.discCount === 3) return 'Triple'
  return `${record.discCount}x LP`
}
