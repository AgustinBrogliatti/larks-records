// Edge Function de Supabase: intermediaria entre la web y la API MiCorreo v1 de Correo
// Argentino. Las credenciales viven como secretos de Supabase, nunca en el navegador.
// Ver supabase/functions/correo-argentino/README.md para desplegarla.
import { createClient } from 'npm:@supabase/supabase-js@2'
import { createHandler } from './handler.ts'
import type { AgenciesCache, OrdersStore } from './handler.ts'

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

// Resultado de la carga del envío en MiCorreo, a la vista en el Table Editor de orders.
const orders: OrdersStore = {
  async markCorreo(orderId, result) {
    const { error } = await supabase
      .from('orders')
      .update({
        correo_status: result.status,
        correo_imported_at: result.status === 'importado' ? new Date().toISOString() : null,
        correo_error: result.error ?? null,
      })
      .eq('id', orderId)
    if (error) console.error('correo-argentino: no se pudo anotar el resultado en el pedido', error)
  },
}

// Producción es la URL por defecto (CA_BASE_URL del .env.correo local no se usa). El customerId sale de
// CORREO_CUSTOMER_ID o CA_CUSTOMER_ID (tu número de cliente de MiCorreo); si no hay ninguno, se obtiene
// validando tu cuenta de MiCorreo. CORREO_CUSTOMER_ID tiene prioridad, para poder probar contra test.
const handle = createHandler({
  cache,
  orders,
  env: {
    customerId: Deno.env.get('CORREO_CUSTOMER_ID') || Deno.env.get('CA_CUSTOMER_ID') || undefined,
    webhookSecret: Deno.env.get('WEBHOOK_SECRET') || undefined,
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

  const result = await handle(input, req.headers.get('x-webhook-secret') ?? undefined)
  return Response.json(result.body, { status: result.status, headers: corsHeaders })
})
