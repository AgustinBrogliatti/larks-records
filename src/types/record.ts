export type RecordCondition = 'Nuevo' | 'Usado'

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
}
