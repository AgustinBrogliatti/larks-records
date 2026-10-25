<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useSiteStore } from '@/stores/site'
import { getStock } from '@/types/record'
import { buildUnavailableMessage, findUnavailableRecordIds } from '@/services/availability'

const router = useRouter()
const cartStore = useCartStore()
const siteStore = useSiteStore()
const checkingAvailability = ref(false)

async function goToCheckout() {
  if (checkingAvailability.value || siteStore.isClosed) return
  checkingAvailability.value = true
  try {
    const unavailableIds = await findUnavailableRecordIds(cartStore.items)
    if (unavailableIds.size > 0) {
      const names = cartStore.items
        .filter((item) => unavailableIds.has(item.record.id))
        .map((item) => `${item.record.artist} - ${item.record.album}`)
      for (const id of unavailableIds) {
        cartStore.removeItem(id)
      }
      cartStore.setNotice(buildUnavailableMessage(names, cartStore.items.length > 0))
      return
    }
    cartStore.setNotice(null)
    router.push('/checkout')
  } catch {
    cartStore.setNotice('No pudimos verificar la disponibilidad de tu pedido. Probá de nuevo en un momento.')
  } finally {
    checkingAvailability.value = false
  }
}
</script>

<template>
  <div class="mx-auto max-w-4xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Carrito</h1>

    <div v-if="cartStore.notice" class="mb-6 flex items-start justify-between gap-3 rounded border border-red-300 bg-red-50 p-3 text-sm text-red-700">
      <p>{{ cartStore.notice }}</p>
      <button type="button" class="shrink-0 text-red-700 hover:text-red-900" aria-label="Cerrar aviso" @click="cartStore.setNotice(null)">
        ✕
      </button>
    </div>

    <p v-if="cartStore.items.length === 0" class="text-neutral-500">
      Tu carrito está vacío.
      <RouterLink to="/catalogo" class="text-maroon underline">Ver catálogo</RouterLink>
    </p>

    <div v-else class="flex flex-col gap-8">
      <ul class="divide-y divide-neutral-200 border-y border-neutral-200">
        <li v-for="item in cartStore.items" :key="item.record.id" class="flex flex-col gap-3 py-4 sm:flex-row sm:items-center sm:gap-4">
          <div class="flex items-center gap-4 sm:contents">
            <RouterLink :to="{ name: 'record-detail', params: { id: item.record.id } }" class="shrink-0">
              <img
                :src="item.record.images[0]"
                :alt="`${item.record.artist} - ${item.record.album}`"
                class="h-20 w-20 rounded object-cover"
              />
            </RouterLink>
            <div class="min-w-0 flex-1">
              <p class="text-sm text-neutral-500">{{ item.record.artist }}</p>
              <p class="font-medium">{{ item.record.album }}</p>
              <p class="text-sm text-maroon">$ {{ item.record.price.toLocaleString('es-AR') }}</p>
            </div>
          </div>
          <div class="flex items-center justify-between gap-3 sm:contents">
            <div class="flex items-center rounded border border-neutral-300">
              <button
                type="button"
                class="px-3 py-1.5 text-neutral-500 hover:text-neutral-900"
                aria-label="Restar cantidad"
                @click="cartStore.setQuantity(item.record.id, item.quantity - 1)"
              >
                −
              </button>
              <span class="min-w-[2ch] text-center text-sm">{{ item.quantity }}</span>
              <button
                type="button"
                class="px-3 py-1.5 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
                aria-label="Sumar cantidad"
                :disabled="item.quantity >= getStock(item.record)"
                @click="cartStore.setQuantity(item.record.id, item.quantity + 1)"
              >
                +
              </button>
            </div>
            <p class="text-right font-medium sm:w-24">
              $ {{ (item.record.price * item.quantity).toLocaleString('es-AR') }}
            </p>
            <button
              type="button"
              class="shrink-0 pl-2 pr-1 text-sm text-neutral-400 hover:text-maroon sm:pr-0"
              aria-label="Quitar del carrito"
              @click="cartStore.removeItem(item.record.id)"
            >
              Quitar
            </button>
          </div>
        </li>
      </ul>

      <div class="flex justify-end">
        <div class="w-full max-w-xs">
          <div class="flex items-center justify-between text-sm text-neutral-500">
            <span>Subtotal</span>
            <span class="text-lg font-semibold text-neutral-900">
              $ {{ cartStore.subtotal.toLocaleString('es-AR') }}
            </span>
          </div>
          <button
            type="button"
            class="mt-4 block w-full rounded bg-maroon px-6 py-3 text-center text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark disabled:cursor-not-allowed disabled:bg-neutral-300"
            :disabled="checkingAvailability || siteStore.isClosed"
            @click="goToCheckout"
          >
            {{ siteStore.isClosed ? 'Compras pausadas' : checkingAvailability ? 'Verificando disponibilidad...' : 'Finalizar compra' }}
          </button>
          <p v-if="siteStore.isClosed" class="mt-2 text-xs text-neutral-500">{{ siteStore.detail }}</p>
        </div>
      </div>
    </div>
  </div>
</template>
