import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'
import type { StickerOrderLine } from '@/stores/cart'

export type ShippingMethod = 'pickup-la-plata' | 'pickup-caba' | 'branch' | 'home'

interface OrderItem {
  record: VinylRecord
  quantity: number
}

interface CustomerInfo {
  name: string
  phone: string
  email: string
  address: string
  locality: string
  province: string
  postalCode: string
  branchName: string
}

interface Order {
  items: OrderItem[]
  stickers: StickerOrderLine[]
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
      stickers: StickerOrderLine[],
      subtotal: number,
      shippingMethod: ShippingMethod,
      shippingLabel: string,
      shippingCost: number,
      customer: CustomerInfo,
    ) {
      this.lastOrder = {
        items,
        stickers,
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
