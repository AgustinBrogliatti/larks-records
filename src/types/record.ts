export type RecordCondition = 'Nuevo' | 'Usado'

// Todos los campos son opcionales a propósito: cada disco muestra solo los
// datos de edición que realmente tiene (ver RecordDetailView).
export interface EditionDetails {
  editionYear?: number
  label?: string
  vinylColor?: string
  isDouble?: boolean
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
  condition: RecordCondition
  genre: string
  year: number
  description: string
  images: string[]
  featured?: boolean
  createdAt?: string
  editionDetails?: EditionDetails
  // Cantidad disponible. Si no se especifica, se asume 1 (la mayoría son piezas únicas). 0 = vendido.
  stock?: number
  // true = disco "a pedido": no hay stock físico, se consulta disponibilidad y se reserva con seña.
  preOrder?: boolean
}

export function getStock(record: VinylRecord): number {
  return record.stock ?? 1
}

export function isSoldOut(record: VinylRecord): boolean {
  return getStock(record) === 0
}
