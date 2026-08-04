import type { EditionDetails, VinylRecord } from '@/types/record'
import { supabase } from '@/lib/supabaseClient'

interface RecordRow {
  id: number
  artist: string
  album: string
  price: number
  condition: 'Nuevo' | 'Usado'
  genre: string
  year: number
  description: string
  images: string[]
  featured: boolean
  created_at: string
  stock: number
  pre_order: boolean
  edition_details: EditionDetails | null
}

function mapRow(row: RecordRow): VinylRecord {
  return {
    id: row.id,
    artist: row.artist,
    album: row.album,
    price: row.price,
    condition: row.condition,
    genre: row.genre,
    year: row.year,
    description: row.description,
    images: row.images,
    featured: row.featured,
    createdAt: row.created_at,
    stock: row.stock,
    preOrder: row.pre_order,
    editionDetails: row.edition_details ?? undefined,
  }
}

export async function getAllRecords(): Promise<VinylRecord[]> {
  const { data, error } = await supabase.from('records').select('*')
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map(mapRow)
}

export async function getRecordById(id: number): Promise<VinylRecord | undefined> {
  const { data, error } = await supabase.from('records').select('*').eq('id', id).maybeSingle()
  if (error) throw new Error(error.message)
  return data ? mapRow(data as RecordRow) : undefined
}

export async function getFeaturedRecords(): Promise<VinylRecord[]> {
  const { data, error } = await supabase.from('records').select('*').eq('featured', true)
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map(mapRow)
}

export async function getLatestRecords(limit = 6): Promise<VinylRecord[]> {
  const { data, error } = await supabase
    .from('records')
    .select('*')
    .order('created_at', { ascending: false })
    .limit(limit)
  if (error) throw new Error(error.message)
  return (data as RecordRow[]).map(mapRow)
}
