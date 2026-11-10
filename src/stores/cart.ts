import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'
import { getStock } from '@/types/record'
import { STICKER_PRICE, getSticker } from '@/data/stickers'
import { useStickerStockStore } from '@/stores/stickerStock'

interface CartItem {
  record: VinylRecord
  quantity: number
}

interface StickerLine {
  slug: string
  quantity: number
}

// Línea de sticker tal como se muestra y se guarda en el pedido. El de regalo va aparte, a $0.
export interface StickerOrderLine {
  slug: string
  name: string
  image: string
  thumb: string
  quantity: number
  unitPrice: number
  gift: boolean
}

interface CartState {
  items: CartItem[]
  stickers: StickerLine[]
  // Sticker de regalo: 1 a elección con cualquier compra de discos. Solo vale si hay discos en el carrito.
  giftSticker: string | null
  notice: string | null
}

const STORAGE_KEY = 'larks-records-cart'
const STICKERS_STORAGE_KEY = 'larks-records-stickers'

function loadFromStorage(): CartItem[] {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    return raw ? JSON.parse(raw) : []
  } catch {
    return []
  }
}

function loadStickersFromStorage(): { stickers: StickerLine[]; giftSticker: string | null } {
  try {
    const raw = localStorage.getItem(STICKERS_STORAGE_KEY)
    if (!raw) return { stickers: [], giftSticker: null }
    const parsed = JSON.parse(raw) as { stickers?: StickerLine[]; giftSticker?: string | null }
    // Si un diseño se sacó del listado, se descarta del carrito guardado.
    const stickers = (parsed.stickers ?? []).filter((line) => getSticker(line.slug) && line.quantity > 0)
    const giftSticker = parsed.giftSticker && getSticker(parsed.giftSticker) ? parsed.giftSticker : null
    return { stickers, giftSticker }
  } catch {
    return { stickers: [], giftSticker: null }
  }
}

export const useCartStore = defineStore('cart', {
  state: (): CartState => ({
    items: loadFromStorage(),
    ...loadStickersFromStorage(),
    notice: null,
  }),

  getters: {
    stickerCount: (state): number => state.stickers.reduce((sum, line) => sum + line.quantity, 0),
    itemCount(): number {
      return this.items.reduce((sum, item) => sum + item.quantity, 0) + this.stickerCount
    },
    isEmpty: (state): boolean => state.items.length === 0 && state.stickers.length === 0,
    giftEligible: (state): boolean => state.items.length > 0,
    activeGiftSticker(): string | null {
      return this.giftEligible ? this.giftSticker : null
    },
    // Cuántos se pueden comprar de un diseño: su stock menos la unidad de regalo si es ese mismo diseño.
    stickerMax(): (slug: string) => number {
      const stock = useStickerStockStore()
      return (slug) => Math.max(stock.stockOf(slug) - (this.activeGiftSticker === slug ? 1 : 0), 0)
    },
    recordsSubtotal: (state): number => state.items.reduce((sum, item) => sum + item.record.price * item.quantity, 0),
    stickersSubtotal(): number {
      return this.stickerCount * STICKER_PRICE
    },
    subtotal(): number {
      return this.recordsSubtotal + this.stickersSubtotal
    },
    // Stickers pagos (en el orden en que se agregaron) y, si corresponde, el de regalo al final.
    stickerOrderLines(): StickerOrderLine[] {
      const lines: StickerOrderLine[] = []
      for (const line of this.stickers) {
        const sticker = getSticker(line.slug)
        if (sticker) lines.push({ ...sticker, quantity: line.quantity, unitPrice: STICKER_PRICE, gift: false })
      }
      const gift = this.activeGiftSticker ? getSticker(this.activeGiftSticker) : undefined
      if (gift) lines.push({ ...gift, quantity: 1, unitPrice: 0, gift: true })
      return lines
    },
  },

  actions: {
    persist() {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(this.items))
      localStorage.setItem(
        STICKERS_STORAGE_KEY,
        JSON.stringify({ stickers: this.stickers, giftSticker: this.giftSticker }),
      )
    },

    addItem(record: VinylRecord, quantity = 1) {
      const stock = getStock(record)
      const existing = this.items.find((item) => item.record.id === record.id)
      if (existing) {
        existing.quantity = Math.min(existing.quantity + quantity, stock)
      } else {
        this.items.push({ record, quantity: Math.min(quantity, stock) })
      }
      this.persist()
    },

    removeItem(recordId: number) {
      this.items = this.items.filter((item) => item.record.id !== recordId)
      this.persist()
    },

    addSticker(slug: string, quantity = 1) {
      const max = this.stickerMax(slug)
      if (max === 0) return
      const existing = this.stickers.find((line) => line.slug === slug)
      if (existing) {
        existing.quantity = Math.min(existing.quantity + quantity, max)
      } else {
        this.stickers.push({ slug, quantity: Math.min(quantity, max) })
      }
      this.persist()
    },

    setStickerQuantity(slug: string, quantity: number) {
      if (quantity <= 0) {
        this.removeSticker(slug)
        return
      }
      const line = this.stickers.find((line) => line.slug === slug)
      if (!line) return
      line.quantity = Math.min(quantity, this.stickerMax(slug))
      this.persist()
    },

    removeSticker(slug: string) {
      this.stickers = this.stickers.filter((line) => line.slug !== slug)
      this.persist()
    },

    setGiftSticker(slug: string | null) {
      this.giftSticker = slug && getSticker(slug) && useStickerStockStore().stockOf(slug) > 0 ? slug : null
      // La unidad de regalo sale del mismo stock: si ya llevaba todas las de ese diseño, se baja una.
      const line = this.stickers.find((line) => line.slug === this.activeGiftSticker)
      if (line && line.quantity > this.stickerMax(line.slug)) this.setStickerQuantity(line.slug, this.stickerMax(line.slug))
      this.persist()
    },

    // Ajusta el carrito al stock actual de stickers (el regalo tiene prioridad sobre los pagos del mismo
    // diseño). Devuelve los nombres de los diseños que se tuvieron que ajustar.
    clampStickersToStock(): string[] {
      const stock = useStickerStockStore()
      const adjusted: string[] = []
      if (this.giftSticker && stock.stockOf(this.giftSticker) === 0) {
        adjusted.push(getSticker(this.giftSticker)?.name ?? this.giftSticker)
        this.giftSticker = null
      }
      for (const line of [...this.stickers]) {
        const max = this.stickerMax(line.slug)
        if (line.quantity > max) {
          adjusted.push(getSticker(line.slug)?.name ?? line.slug)
          this.setStickerQuantity(line.slug, max)
        }
      }
      this.persist()
      return adjusted
    },

    setNotice(message: string | null) {
      this.notice = message
    },

    clear() {
      this.items = []
      this.stickers = []
      this.giftSticker = null
      this.persist()
    },

    setQuantity(recordId: number, quantity: number) {
      if (quantity <= 0) {
        this.removeItem(recordId)
        return
      }
      const item = this.items.find((item) => item.record.id === recordId)
      if (!item) return
      item.quantity = Math.min(quantity, getStock(item.record))
      this.persist()
    },
  },
})
