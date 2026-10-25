import { supabase } from '@/lib/supabaseClient'

export interface CorreoBranch {
  code: string
  name: string
  address: string
  city: string
  postalCode: string
  hours: string
}

export interface BranchSearchResult {
  branches: CorreoBranch[]
  total: number
}

// Busca sucursales de Correo Argentino donde retirar un envío. La consulta la hace la Edge
// Function `correo-argentino` (supabase/functions/correo-argentino), que guarda las credenciales
// de Correo y cachea la lista. `query` es un código postal de 4 dígitos o texto (localidad, calle).
export async function searchBranches(provinceCode: string, query: string): Promise<BranchSearchResult> {
  const { data, error } = await supabase.functions.invoke<BranchSearchResult>('correo-argentino', {
    body: { action: 'agencies', provinceCode, query },
  })
  if (error || !data || !Array.isArray(data.branches)) {
    throw new Error('No se pudieron cargar las sucursales de Correo Argentino')
  }
  return data
}
