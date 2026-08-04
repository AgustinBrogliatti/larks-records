import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'

export type ShippingMethod = 'branch' | 'home'

interface OrderItem {
  record: VinylRecord
  quantity: number
}

interface Order {
  items: OrderItem[]
  subtotal: number
  shippingMethod: ShippingMethod
  shippingCost: number
  total: number
  placedAt: string
}

interface CheckoutState {
  lastOrder: Order | null
}

export const useCheckoutStore = defineStore('checkout', {
  state: (): CheckoutState => ({
    lastOrder: null,
  }),

  actions: {
    placeOrder(items: OrderItem[], subtotal: number, shippingMethod: ShippingMethod, shippingCost: number) {
      this.lastOrder = {
        items,
        subtotal,
        shippingMethod,
        shippingCost,
        total: subtotal + shippingCost,
        placedAt: new Date().toISOString(),
      }
    },
  },
})
