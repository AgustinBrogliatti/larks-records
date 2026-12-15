import type { VinylRecord } from '@/types/record'

// Texto -> slug de URL: sin tildes, en minúsculas y con guiones ("Björk – Post" -> "bjork-post").
export function slugify(value: string): string {
  return value
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/&/g, ' and ')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
}

// El slug de cada disco es el nombre de la carpeta de sus fotos (/records/boards-of-canada-hi-scores/1.jpg),
// que ya es único por edición y no cambia aunque se ajuste el precio o el stock. Si un disco no sigue
// esa convención se arma a partir del artista y el título.
export function getRecordSlug(record: Pick<VinylRecord, 'id' | 'artist' | 'album' | 'images'>): string {
  const folder = record.images?.[0]?.match(/^\/records\/([^/]+)\//)?.[1]
  return folder ?? (slugify(`${record.artist} ${record.album}`) || String(record.id))
}

export function getRecordPath(record: Pick<VinylRecord, 'id' | 'artist' | 'album' | 'images'>): string {
  return `/discos/${getRecordSlug(record)}`
}
