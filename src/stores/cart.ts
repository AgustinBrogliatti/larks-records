import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'
import { getStock } from '@/types/record'

interface CartItem {
  record: VinylRecord
  quantity: number
}

interface CartState {
  items: CartItem[]
  notice: string | null
}

const STORAGE_KEY = 'larks-records-cart'

function loadFromStorage(): CartItem[] {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    return raw ? JSON.parse(raw) : []
  } catch {
    return []
  }
}

export const useCartStore = defineStore('cart', {
  state: (): CartState => ({
    items: loadFromStorage(),
    notice: null,
  }),

  getters: {
    itemCount: (state): number => state.items.reduce((sum, item) => sum + item.quantity, 0),
    subtotal: (state): number => state.items.reduce((sum, item) => sum + item.record.price * item.quantity, 0),
  },

  actions: {
    persist() {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(this.items))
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

    setNotice(message: string | null) {
      this.notice = message
    },

    clear() {
      this.items = []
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
