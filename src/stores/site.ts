import { defineStore } from 'pinia'
import { getSiteSettings } from '@/services/siteService'

interface SiteState {
  closedFrom: string | null
  closedUntil: string | null
  message: string | null
  // Hora actual; se refresca sola para que el cierre empiece y termine sin recargar la página.
  now: number
}

const CLOCK_TICK_MS = 30 * 1000
const RELOAD_MS = 5 * 60 * 1000
const TIME_ZONE = 'America/Argentina/Buenos_Aires'

let started = false

// "sábado 7 de noviembre a las 20:00", siempre en hora de Argentina.
function formatReopening(isoDate: string): string {
  const parts = new Intl.DateTimeFormat('es-AR', {
    weekday: 'long',
    day: 'numeric',
    month: 'long',
    hour: '2-digit',
    minute: '2-digit',
    hourCycle: 'h23',
    timeZone: TIME_ZONE,
  }).formatToParts(new Date(isoDate))
  const get = (type: string) => parts.find((part) => part.type === type)?.value ?? ''
  return `${get('weekday')} ${get('day')} de ${get('month')} a las ${get('hour')}:${get('minute')}`
}

export const useSiteStore = defineStore('site', {
  state: (): SiteState => ({
    closedFrom: null,
    closedUntil: null,
    message: null,
    now: Date.now(),
  }),

  getters: {
    // Compras pausadas: estamos dentro del rango de cierre. Sin fechas cargadas, la tienda está abierta.
    isClosed: (state): boolean => {
      if (!state.closedFrom || !state.closedUntil) return false
      return state.now >= new Date(state.closedFrom).getTime() && state.now < new Date(state.closedUntil).getTime()
    },
    headline: (state): string => state.message?.trim() || 'Estamos de evento.',
    detail: (state): string =>
      state.closedUntil
        ? `Podés ver el catálogo, las compras se reabren el ${formatReopening(state.closedUntil)}.`
        : 'Podés ver el catálogo, las compras están pausadas por ahora.',
  },

  actions: {
    async load() {
      try {
        const settings = await getSiteSettings()
        this.closedFrom = settings.closedFrom
        this.closedUntil = settings.closedUntil
        this.message = settings.message
      } catch {
        // Si no se puede leer la configuración la tienda queda abierta: un error acá nunca la tiene que cerrar.
      }
    },

    // Carga la configuración, la vuelve a pedir cada 5 minutos (por si cambiaste el cierre) y mantiene la hora al día.
    start() {
      if (started) return
      started = true
      void this.load()
      setInterval(() => {
        this.now = Date.now()
      }, CLOCK_TICK_MS)
      setInterval(() => void this.load(), RELOAD_MS)
    },
  },
})
