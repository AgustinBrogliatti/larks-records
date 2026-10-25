// Edge Function de Supabase: intermediaria entre la web y la API MiCorreo v1 de Correo
// Argentino. Las credenciales viven como secretos de Supabase, nunca en el navegador.
// Ver supabase/functions/correo-argentino/README.md para desplegarla.
import { createClient } from 'npm:@supabase/supabase-js@2'
import { createHandler } from './handler.ts'
import type { AgenciesCache } from './handler.ts'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const supabase = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!)

// Las sucursales casi no cambian: se guardan por provincia en la tabla correo_agencies.
const cache: AgenciesCache = {
  async get(provinceCode) {
    const { data, error } = await supabase
      .from('correo_agencies')
      .select('agencies, updated_at')
      .eq('province_code', provinceCode)
      .maybeSingle()
    if (error || !data) return null
    return { agencies: data.agencies, updatedAt: data.updated_at }
  },
  async set(provinceCode, agencies) {
    const { error } = await supabase
      .from('correo_agencies')
      .upsert({ province_code: provinceCode, agencies, updated_at: new Date().toISOString() })
    if (error) console.error('correo-argentino: no se pudo guardar el caché', error)
  },
}

// CA_BASE_URL y CA_CUSTOMER_ID del .env.correo local apuntan al ambiente de test y no se usan acá:
// producción es la URL por defecto y el customerId se obtiene de la cuenta de MiCorreo.
const handle = createHandler({
  cache,
  env: {
    baseUrl: Deno.env.get('CORREO_API_BASE_URL') ?? 'https://api.correoargentino.com.ar/micorreo/v1',
    user: Deno.env.get('CA_USER') ?? '',
    password: Deno.env.get('CA_PASSWORD') ?? '',
    micorreoEmail: Deno.env.get('CA_MICORREO_EMAIL') ?? '',
    micorreoPassword: Deno.env.get('CA_MICORREO_PASSWORD') ?? '',
  },
})

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders })

  let input: unknown
  try {
    input = await req.json()
  } catch {
    return Response.json({ error: 'Pedido inválido' }, { status: 400, headers: corsHeaders })
  }

  const result = await handle(input)
  return Response.json(result.body, { status: result.status, headers: corsHeaders })
})
