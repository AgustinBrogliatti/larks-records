import { defineStore } from 'pinia'
import { getStickerStock } from '@/services/stickersService'

// Si todavía no se pudo leer la tabla (sin conexión, o la migración 017 sin correr) se asume este
// stock, para no mostrar todo agotado. La base igual rechaza el pedido si el stock real no alcanza.
const FALLBACK_STOCK = 5

interface StickerStockState {
  stock: Record<string, number>
  loaded: boolean
}

export const useStickerStockStore = defineStore('stickerStock', {
  state: (): StickerStockState => ({ stock: {}, loaded: false }),

  getters: {
    // Un diseño que la web conoce pero no tiene fila en la tabla se muestra agotado.
    stockOf: (state) => (slug: string): number => state.stock[slug] ?? (state.loaded ? 0 : FALLBACK_STOCK),
  },

  actions: {
    async fetch() {
      try {
        this.stock = await getStickerStock()
        this.loaded = true
      } catch {
        // Se conserva lo último que se leyó (o el stock de respaldo).
      }
    },
  },
})
