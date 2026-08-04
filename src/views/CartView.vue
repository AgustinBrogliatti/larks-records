<script setup lang="ts">
import { useCartStore } from '@/stores/cart'
import { getStock } from '@/types/record'

const cartStore = useCartStore()
</script>

<template>
  <div class="mx-auto max-w-4xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Carrito</h1>

    <p v-if="cartStore.items.length === 0" class="text-neutral-500">
      Tu carrito está vacío.
      <RouterLink to="/catalogo" class="text-maroon underline">Ver catálogo</RouterLink>
    </p>

    <div v-else class="flex flex-col gap-8">
      <ul class="divide-y divide-neutral-200 border-y border-neutral-200">
        <li v-for="item in cartStore.items" :key="item.record.id" class="flex items-center gap-4 py-4">
          <RouterLink :to="{ name: 'record-detail', params: { id: item.record.id } }" class="shrink-0">
            <img
              :src="item.record.images[0]"
              :alt="`${item.record.artist} - ${item.record.album}`"
              class="h-20 w-20 rounded object-cover"
            />
          </RouterLink>
          <div class="flex-1">
            <p class="text-sm text-neutral-500">{{ item.record.artist }}</p>
            <p class="font-medium">{{ item.record.album }}</p>
            <p class="text-sm text-maroon">$ {{ item.record.price.toLocaleString('es-AR') }}</p>
          </div>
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
          <p class="w-24 text-right font-medium">
            $ {{ (item.record.price * item.quantity).toLocaleString('es-AR') }}
          </p>
          <button
            type="button"
            class="text-sm text-neutral-400 hover:text-maroon"
            aria-label="Quitar del carrito"
            @click="cartStore.removeItem(item.record.id)"
          >
            Quitar
          </button>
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
          <RouterLink
            to="/checkout"
            class="mt-4 block rounded bg-maroon px-6 py-3 text-center text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark"
          >
            Finalizar compra
          </RouterLink>
        </div>
      </div>
    </div>
  </div>
</template>
