import type { EditionDetails, VinylRecord } from '@/types/record'
import { supabase } from '@/lib/supabaseClient'

interface RecordRow {
  id: number
  artist: string
  album: string
  price: number
  original_price: number | null
  condition: 'Nuevo' | 'Usado'
  condition_grade: string | null
  genre: string
  subgenres: string[] | null
  year: number
  description: string
  images: string[]
  featured: boolean
  created_at: string
  disc_count: number | null
  stock: number
  pre_order: boolean
  coming_soon: boolean
  edition_details: EditionDetails | null
  reserved_until: string | null
}

// El catálogo no necesita la descripción ni los datos de edición (son lo más pesado de cada fila):
// se piden recién al abrir el disco. Todo lo que muestra una tarjeta está en estas columnas.
const LIST_COLUMNS =
  'id,artist,album,price,original_price,condition,condition_grade,genre,subgenres,year,images,featured,created_at,disc_count,stock,pre_order,coming_soon,reserved_until'

function mapRow(row: RecordRow, detailLoaded = true): VinylRecord {
  return {
    id: row.id,
    artist: row.artist,
    album: row.album,
    price: row.price,
    originalPrice: row.original_price ?? undefined,
    condition: row.condition,
    conditionGrade: row.condition_grade ?? undefined,
    genre: row.genre,
    subgenres: row.subgenres ?? undefined,
    year: row.year,
    description: row.description ?? '',
    images: row.images,
    featured: row.featured,
    createdAt: row.created_at,
    discCount: row.disc_count ?? undefined,
    stock: row.stock,
    preOrder: row.pre_order,
    comingSoon: row.coming_soon,
    editionDetails: row.edition_details ?? undefined,
    reservedUntil: row.reserved_until ?? undefined,
    detailLoaded,
  }
}

// Reserva por 24hs TODOS los discos pedidos a la vez (ver reserve_records() en
// Supabase). Es todo o nada: si alguno ya no está disponible, no reserva
// ninguno. Devuelve, para cada id pedido, si quedó reservado.
export async function reserveRecords(ids: number[]): Promise<{ id: number; reserved: boolean }[]> {
  if (ids.length === 0) return []
  const { data, error } = await supabase.rpc('reserve_records', { p_record_ids: ids })
  if (error) throw new Error(error.message)
  return (data as { record_id: number; reserved: boolean }[]).map((row) => ({
    id: row.record_id,
    reserved: row.reserved,
  }))
}

// Trae el estado actual (stock, reserva) de un conjunto de discos, sin
// reservar nada. Se usa para chequear disponibilidad antes de avanzar del
// carrito al checkout, o antes de confirmar la compra.
export async function getRecordsByIds(ids: number[]): Promise<VinylRecord[]> {
  if (ids.length === 0) return []
  const { data, error } = await supabase.from('records').select('*').in('id', ids)
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map((row) => mapRow(row))
}

export async function getAllRecords(): Promise<VinylRecord[]> {
  const { data, error } = await supabase.from('records').select(LIST_COLUMNS)
  if (error) throw new Error(error.message)
  // Las filas del listado no traen descripción ni edición: quedan marcadas como incompletas.
  return (data as unknown as RecordRow[]).map((row) => mapRow(row, false))
}

export async function getRecordById(id: number): Promise<VinylRecord | undefined> {
  const { data, error } = await supabase.from('records').select('*').eq('id', id).maybeSingle()
  if (error) throw new Error(error.message)
  return data ? mapRow(data as RecordRow) : undefined
}

export async function getFeaturedRecords(): Promise<VinylRecord[]> {
  const { data, error } = await supabase.from('records').select('*').eq('featured', true)
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map((row) => mapRow(row))
}

export async function getLatestRecords(limit = 6): Promise<VinylRecord[]> {
  const { data, error } = await supabase
    .from('records')
    .select('*')
    .order('created_at', { ascending: false })
    .limit(limit)
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map((row) => mapRow(row))
}
