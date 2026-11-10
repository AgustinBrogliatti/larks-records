import { supabase } from '@/lib/supabaseClient'

// Stock actual de cada diseño (tabla stickers, ver supabase/migration_017_stickers.sql).
export async function getStickerStock(): Promise<Record<string, number>> {
  const { data, error } = await supabase.from('stickers').select('slug,stock')
  if (error) throw new Error(error.message)
  return Object.fromEntries((data as { slug: string; stock: number }[]).map((row) => [row.slug, row.stock]))
}

// La base rechaza el pedido con "sticker_unavailable:<slug>" si no alcanza el stock de algún diseño.
export function isStickerUnavailableError(error: unknown): boolean {
  return error instanceof Error && error.message.includes('sticker_unavailable')
}
