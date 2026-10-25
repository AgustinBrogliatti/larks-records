// Cliente y manejador de la API MiCorreo v1 de Correo Argentino. Sin APIs de Deno:
// recibe el entorno, fetch y el caché como dependencias, así se prueba con node.
import { searchBranches, slimAgencies } from './agencies.ts'
import type { Branch, RawAgency } from './agencies.ts'

export interface CorreoEnv {
  baseUrl: string
  user: string
  password: string
  micorreoEmail: string
  micorreoPassword: string
}

export interface CachedAgencies {
  agencies: Branch[]
  updatedAt: string
}

export interface AgenciesCache {
  get(provinceCode: string): Promise<CachedAgencies | null>
  set(provinceCode: string, agencies: Branch[]): Promise<void>
}

export interface HandlerDeps {
  env: CorreoEnv
  cache: AgenciesCache
  fetchFn?: typeof fetch
  now?: () => number
  sleep?: (ms: number) => Promise<void>
}

export interface ShippingQuote {
  branch: number | null
  home: number | null
}

export interface HandlerResult {
  status: number
  body: Record<string, unknown>
}

const PROVINCE_CODES = 'ABCDEFGHJKLMNPQRSTUVWXYZ'

// Los envíos salen de La Plata, en una caja de vinilo estándar (cm).
const ORIGIN_POSTAL_CODE = '1900'
const PACKAGE_CM = { height: 4, width: 35, length: 35 }
const MAX_WEIGHT_GRAMS = 25000 // tope de MiCorreo
const QUOTE_TTL_MS = 60 * 60 * 1000
const PRICE_ROUNDING = 100
const CACHE_TTL_MS = 7 * 24 * 60 * 60 * 1000
const MAX_ATTEMPTS = 3
const RESULT_LIMIT = 20

// MiCorreo falla de forma intermitente (respuestas vacías, redirecciones, 5xx), así que
// cada llamada se reintenta con espera creciente.
class UpstreamError extends Error {}

export function createCorreoClient(deps: HandlerDeps) {
  const fetchFn = deps.fetchFn ?? fetch
  const sleep = deps.sleep ?? ((ms: number) => new Promise<void>((resolve) => setTimeout(resolve, ms)))
  const now = deps.now ?? Date.now
  const { env } = deps

  let session: { token: string; customerId: string; expiresAt: number } | null = null

  async function call(path: string, init: RequestInit): Promise<unknown> {
    const response = await fetchFn(`${env.baseUrl}${path}`, init)
    const text = await response.text()
    let data: unknown
    try {
      data = JSON.parse(text)
    } catch {
      throw new UpstreamError(`Respuesta no válida (${response.status})`)
    }
    if (!response.ok) throw new UpstreamError(`MiCorreo respondió ${response.status}`)
    return data
  }

  async function withRetry<T>(task: () => Promise<T>): Promise<T> {
    let lastError: unknown
    for (let attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
      try {
        return await task()
      } catch (error) {
        lastError = error
        session = null
        if (attempt < MAX_ATTEMPTS - 1) await sleep(400 * 2 ** attempt)
      }
    }
    throw lastError
  }

  async function login(): Promise<{ token: string; customerId: string }> {
    if (session && session.expiresAt > now()) return session

    const basic = btoa(`${env.user}:${env.password}`)
    const tokenData = (await call('/token', { method: 'POST', headers: { Authorization: `Basic ${basic}` } })) as {
      token?: string
    }
    if (!tokenData.token) throw new UpstreamError('MiCorreo no devolvió token')

    const validated = (await call('/users/validate', {
      method: 'POST',
      headers: { Authorization: `Bearer ${tokenData.token}`, 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: env.micorreoEmail, password: env.micorreoPassword }),
    })) as { customerId?: string }
    if (!validated.customerId) throw new UpstreamError('MiCorreo no devolvió customerId')

    // El token dura unas 3 horas; renovamos a las 2 para no usar uno vencido.
    session = { token: tokenData.token, customerId: validated.customerId, expiresAt: now() + 2 * 60 * 60 * 1000 }
    return session
  }

  return {
    // Cotiza el servicio Clásico a sucursal y a domicilio en una sola llamada.
    // Devuelve el precio de Correo redondeado hacia arriba a los $100.
    async quote(postalCode: string, weightGrams: number): Promise<ShippingQuote> {
      return withRetry(async () => {
        const { token, customerId } = await login()
        const data = (await call('/rates', {
          method: 'POST',
          headers: { Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
          body: JSON.stringify({
            customerId,
            postalCodeOrigin: ORIGIN_POSTAL_CODE,
            postalCodeDestination: postalCode,
            dimensions: { weight: weightGrams, ...PACKAGE_CM },
          }),
        })) as { rates?: { deliveredType: string; productType: string; price: number }[] }
        if (!Array.isArray(data.rates)) throw new UpstreamError('Cotización inválida')

        const priceFor = (deliveredType: string): number | null => {
          const rate = data.rates!.find((r) => r.deliveredType === deliveredType && r.productType === 'CP')
          return rate && rate.price > 0 ? Math.ceil(rate.price / PRICE_ROUNDING) * PRICE_ROUNDING : null
        }
        const quote = { branch: priceFor('S'), home: priceFor('D') }
        if (quote.branch === null && quote.home === null) throw new UpstreamError('Sin precios para ese destino')
        return quote
      })
    },

    async fetchAgencies(provinceCode: string): Promise<Branch[]> {
      return withRetry(async () => {
        const { token, customerId } = await login()
        const query = new URLSearchParams({ customerId, provinceCode })
        const data = await call(`/agencies?${query}`, { headers: { Authorization: `Bearer ${token}` } })
        if (!Array.isArray(data)) throw new UpstreamError('Lista de sucursales inválida')
        return slimAgencies(data as RawAgency[])
      })
    },
  }
}

export function createHandler(deps: HandlerDeps) {
  const client = createCorreoClient(deps)
  const now = deps.now ?? Date.now

  async function loadAgencies(provinceCode: string): Promise<{ agencies: Branch[]; stale: boolean }> {
    const cached = await deps.cache.get(provinceCode)
    const fresh = cached && now() - new Date(cached.updatedAt).getTime() < CACHE_TTL_MS
    if (cached && fresh) return { agencies: cached.agencies, stale: false }

    try {
      const agencies = await client.fetchAgencies(provinceCode)
      if (agencies.length === 0) throw new UpstreamError('MiCorreo devolvió una lista vacía')
      await deps.cache.set(provinceCode, agencies)
      return { agencies, stale: false }
    } catch (error) {
      // Si Correo no responde seguimos con la lista vieja: una sucursal desactualizada es mejor que ninguna.
      if (cached) return { agencies: cached.agencies, stale: true }
      throw error
    }
  }

  // Las cotizaciones se repiten mucho (mismo destino y peso), así que se recuerdan una hora.
  const quotes = new Map<string, { quote: ShippingQuote; expiresAt: number }>()

  async function handleQuote(body: { postalCode?: unknown; weightGrams?: unknown }): Promise<HandlerResult> {
    const postalCode = typeof body.postalCode === 'string' ? (body.postalCode.match(/\d{4}/)?.[0] ?? '') : ''
    const weight = body.weightGrams
    if (!postalCode) return { status: 400, body: { error: 'Código postal no válido' } }
    if (typeof weight !== 'number' || !Number.isInteger(weight) || weight < 1 || weight > MAX_WEIGHT_GRAMS) {
      return { status: 400, body: { error: 'Peso no válido' } }
    }

    const key = `${postalCode}:${weight}`
    const hit = quotes.get(key)
    if (hit && hit.expiresAt > now()) return { status: 200, body: { ...hit.quote } }

    try {
      const quote = await client.quote(postalCode, weight)
      quotes.set(key, { quote, expiresAt: now() + QUOTE_TTL_MS })
      return { status: 200, body: { ...quote } }
    } catch (error) {
      console.error('correo-argentino: no se pudo cotizar el envío', error)
      return { status: 502, body: { error: 'No pudimos cotizar el envío con Correo Argentino' } }
    }
  }

  return async function handle(input: unknown): Promise<HandlerResult> {
    const body = (input ?? {}) as { action?: unknown; provinceCode?: unknown; query?: unknown }

    if (body.action === 'quote') return handleQuote(body as { postalCode?: unknown; weightGrams?: unknown })
    if (body.action !== 'agencies') {
      return { status: 400, body: { error: 'Acción no válida' } }
    }
    const provinceCode = typeof body.provinceCode === 'string' ? body.provinceCode.toUpperCase() : ''
    if (provinceCode.length !== 1 || !PROVINCE_CODES.includes(provinceCode)) {
      return { status: 400, body: { error: 'Provincia no válida' } }
    }
    const query = typeof body.query === 'string' ? body.query.slice(0, 60) : ''

    try {
      const { agencies, stale } = await loadAgencies(provinceCode)
      const result = searchBranches(agencies, query, RESULT_LIMIT)
      return { status: 200, body: { branches: result.branches, total: result.total, stale } }
    } catch (error) {
      console.error('correo-argentino: no se pudieron obtener las sucursales', error)
      return { status: 502, body: { error: 'No pudimos consultar las sucursales de Correo Argentino' } }
    }
  }
}
