import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'

export type ShippingMethod = 'pickup-la-plata' | 'pickup-caba' | 'branch' | 'home'

interface OrderItem {
  record: VinylRecord
  quantity: number
}

interface CustomerInfo {
  name: string
  phone: string
  address: string
}

interface Order {
  items: OrderItem[]
  subtotal: number
  shippingMethod: ShippingMethod
  shippingLabel: string
  shippingCost: number
  total: number
  customer: CustomerInfo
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
    placeOrder(
      items: OrderItem[],
      subtotal: number,
      shippingMethod: ShippingMethod,
      shippingLabel: string,
      shippingCost: number,
      customer: CustomerInfo,
    ) {
      this.lastOrder = {
        items,
        subtotal,
        shippingMethod,
        shippingLabel,
        shippingCost,
        total: subtotal + shippingCost,
        customer,
        placedAt: new Date().toISOString(),
      }
    },
  },
})
