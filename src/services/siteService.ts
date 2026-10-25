import { supabase } from '@/lib/supabaseClient'

export interface SiteSettings {
  closedFrom: string | null
  closedUntil: string | null
  message: string | null
}

// Lee la configuración del sitio (fila única de site_settings): si hay un cierre de compras programado.
export async function getSiteSettings(): Promise<SiteSettings> {
  const { data, error } = await supabase
    .from('site_settings')
    .select('closed_from, closed_until, message')
    .eq('id', 1)
    .maybeSingle()
  if (error) throw new Error(error.message)
  return {
    closedFrom: data?.closed_from ?? null,
    closedUntil: data?.closed_until ?? null,
    message: data?.message ?? null,
  }
}

// La base rechaza reservas y pedidos mientras la tienda está cerrada con el error "store_closed".
export function isStoreClosedError(error: unknown): boolean {
  return error instanceof Error && error.message.includes('store_closed')
}
