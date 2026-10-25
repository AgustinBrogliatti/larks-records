// Lógica pura de sucursales (sin Deno ni red): se prueba con node y la usa handler.ts.

export interface Branch {
  code: string
  name: string
  address: string
  city: string
  postalCode: string
  hours: string
}

// Forma que devuelve MiCorreo en /agencies (solo lo que usamos).
export interface RawAgency {
  code: string
  name: string
  status?: string
  services?: { packageReception?: boolean; pickupAvailability?: boolean }
  location?: {
    address?: {
      streetName?: string | null
      streetNumber?: string | null
      locality?: string | null
      city?: string | null
      postalCode?: string | null
    }
  }
  hours?: Record<string, { start: string; end: string } | null>
}

const DAYS: { key: string; label: string }[] = [
  { key: 'monday', label: 'Lun' },
  { key: 'tuesday', label: 'Mar' },
  { key: 'wednesday', label: 'Mié' },
  { key: 'thursday', label: 'Jue' },
  { key: 'friday', label: 'Vie' },
  { key: 'saturday', label: 'Sáb' },
  { key: 'sunday', label: 'Dom' },
]

function formatTime(raw: string): string {
  const padded = raw.padStart(4, '0')
  return `${padded.slice(0, 2)}:${padded.slice(2)}`
}

// "Lun a Vie 10:00–17:00 · Sáb 10:00–13:00": agrupa días seguidos con el mismo horario.
export function summarizeHours(hours: RawAgency['hours']): string {
  if (!hours) return ''
  const groups: { first: string; last: string; lastIndex: number; range: string }[] = []
  DAYS.forEach((day, index) => {
    const slot = hours[day.key]
    if (!slot || !slot.start || !slot.end) return
    const range = `${formatTime(slot.start)}–${formatTime(slot.end)}`
    const group = groups[groups.length - 1]
    if (group && group.range === range && group.lastIndex === index - 1) {
      group.last = day.label
      group.lastIndex = index
    } else {
      groups.push({ first: day.label, last: day.label, lastIndex: index, range })
    }
  })
  return groups.map((g) => `${g.first === g.last ? g.first : `${g.first} a ${g.last}`} ${g.range}`).join(' · ')
}

function titleCase(text: string): string {
  return text
    .toLowerCase()
    .replace(/(^|[\s.(/-])([a-záéíóúüñ])/g, (_, sep: string, ch: string) => sep + ch.toUpperCase())
    .replace(/\s+/g, ' ')
    .trim()
}

// Deja solo las sucursales donde el cliente puede retirar y reduce cada una a lo que muestra la web.
export function slimAgencies(raw: RawAgency[]): Branch[] {
  const branches: Branch[] = []
  for (const agency of raw) {
    if (agency.status && agency.status !== 'ACTIVE') continue
    if (!agency.services?.pickupAvailability) continue
    const a = agency.location?.address ?? {}
    const street = [a.streetName, a.streetNumber].filter(Boolean).join(' ')
    branches.push({
      code: agency.code,
      name: titleCase(agency.name),
      address: titleCase(street),
      city: titleCase(a.city || a.locality || ''),
      postalCode: a.postalCode ?? '',
      hours: summarizeHours(agency.hours),
    })
  }
  return branches
}

export function normalize(text: string): string {
  return text
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/[^a-z0-9\s]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
}

// "B1900AVW" -> "1900" (los CPA argentinos llevan letra + 4 dígitos + 3 letras).
export function postalDigits(postalCode: string): string {
  return postalCode.match(/\d{4}/)?.[0] ?? ''
}

export interface SearchResult {
  total: number
  branches: Branch[]
}

// Busca por código postal (4 dígitos) o por texto (localidad, nombre o calle).
// Sin texto devuelve las primeras por nombre; la web no lo usa en provincias grandes.
export function searchBranches(branches: Branch[], query: string, limit = 20): SearchResult {
  const q = normalize(query)
  if (!q) {
    const sorted = [...branches].sort((a, b) => a.name.localeCompare(b.name, 'es'))
    return { total: sorted.length, branches: sorted.slice(0, limit) }
  }

  const isPostal = /^\d{4}$/.test(q)
  const tokens = q.split(' ')
  const scored: { branch: Branch; score: number }[] = []

  for (const branch of branches) {
    const name = normalize(branch.name)
    const city = normalize(branch.city)
    const haystack = `${name} ${city} ${normalize(branch.address)}`
    let score = 0

    if (isPostal) {
      const digits = postalDigits(branch.postalCode)
      if (digits === q) score = 100
      else if (digits.startsWith(q.slice(0, 3))) score = 10
    } else if (tokens.every((token) => haystack.includes(token))) {
      score = 1
      if (name.startsWith(q) || city.startsWith(q)) score += 20
      else if (name.includes(q) || city.includes(q)) score += 10
      if (tokens.some((token) => token.length > 2 && name.split(' ').includes(token))) score += 5
    }

    if (score > 0) scored.push({ branch, score })
  }

  scored.sort((a, b) => b.score - a.score || a.branch.name.localeCompare(b.branch.name, 'es'))
  return { total: scored.length, branches: scored.slice(0, limit).map((s) => s.branch) }
}
