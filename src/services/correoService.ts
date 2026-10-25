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

export interface ShippingQuote {
  // Precio del envío a sucursal y a domicilio, o null si Correo no cotiza esa modalidad.
  branch: number | null
  home: number | null
}

// Cotiza el envío (servicio Clásico, desde La Plata) para un código postal y un peso en gramos.
// La función ya devuelve el precio redondeado hacia arriba a los $100.
export async function quoteShipping(postalCode: string, weightGrams: number): Promise<ShippingQuote> {
  const { data, error } = await supabase.functions.invoke<ShippingQuote>('correo-argentino', {
    body: { action: 'quote', postalCode, weightGrams },
  })
  if (error || !data || (data.branch === undefined && data.home === undefined)) {
    throw new Error('No se pudo cotizar el envío con Correo Argentino')
  }
  return data
}
