<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useSiteStore } from '@/stores/site'
import { useStickerStockStore } from '@/stores/stickerStock'
import { getStock } from '@/types/record'
import { getRecordPath } from '@/lib/slug'
import { STICKERS, STICKER_PRICE } from '@/data/stickers'
import { buildUnavailableMessage, findUnavailableRecordIds } from '@/services/availability'

const router = useRouter()
const cartStore = useCartStore()
const siteStore = useSiteStore()
const stickerStock = useStickerStockStore()
const checkingAvailability = ref(false)

// Ajusta los stickers del carrito al stock actual y avisa si hubo que sacar alguno.
async function syncStickerStock(): Promise<boolean> {
  await stickerStock.fetch()
  const adjusted = cartStore.clampStickersToStock()
  if (adjusted.length === 0) return false
  cartStore.setNotice(`Se agotaron stickers mientras armabas el pedido: ${adjusted.join(', ')}. Ajustamos tu carrito.`)
  return true
}

onMounted(syncStickerStock)

async function goToCheckout() {
  if (checkingAvailability.value || siteStore.isClosed) return
  checkingAvailability.value = true
  try {
    if (await syncStickerStock()) return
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

    <p v-if="cartStore.isEmpty" class="text-neutral-500">
      Tu carrito está vacío.
      <RouterLink to="/catalogo" class="text-maroon underline">Ver catálogo</RouterLink>
    </p>

    <div v-else class="flex flex-col gap-8">
      <ul class="divide-y divide-neutral-200 border-y border-neutral-200">
        <li v-for="item in cartStore.items" :key="item.record.id" class="flex flex-col gap-3 py-4 sm:flex-row sm:items-center sm:gap-4">
          <div class="flex items-center gap-4 sm:contents">
            <RouterLink :to="getRecordPath(item.record)" class="shrink-0">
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
        <li v-for="line in cartStore.stickerOrderLines.filter((line) => !line.gift)" :key="line.slug" class="flex flex-col gap-3 py-4 sm:flex-row sm:items-center sm:gap-4">
          <div class="flex items-center gap-4 sm:contents">
            <RouterLink to="/stickers" class="shrink-0">
              <img :src="line.thumb" :alt="`Sticker ${line.name}`" class="h-20 w-20 rounded bg-neutral-100 object-contain" />
            </RouterLink>
            <div class="min-w-0 flex-1">
              <p class="text-sm text-neutral-500">Sticker</p>
              <p class="font-medium">{{ line.name }}</p>
              <p class="text-sm text-maroon">$ {{ STICKER_PRICE.toLocaleString('es-AR') }}</p>
            </div>
          </div>
          <div class="flex items-center justify-between gap-3 sm:contents">
            <div class="flex items-center rounded border border-neutral-300">
              <button
                type="button"
                class="px-3 py-1.5 text-neutral-500 hover:text-neutral-900"
                aria-label="Restar cantidad"
                @click="cartStore.setStickerQuantity(line.slug, line.quantity - 1)"
              >
                −
              </button>
              <span class="min-w-[2ch] text-center text-sm">{{ line.quantity }}</span>
              <button
                type="button"
                class="px-3 py-1.5 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
                aria-label="Sumar cantidad"
                :disabled="line.quantity >= cartStore.stickerMax(line.slug)"
                @click="cartStore.setStickerQuantity(line.slug, line.quantity + 1)"
              >
                +
              </button>
            </div>
            <p class="text-right font-medium sm:w-24">$ {{ (line.unitPrice * line.quantity).toLocaleString('es-AR') }}</p>
            <button
              type="button"
              class="shrink-0 pl-2 pr-1 text-sm text-neutral-400 hover:text-maroon sm:pr-0"
              aria-label="Quitar del carrito"
              @click="cartStore.removeSticker(line.slug)"
            >
              Quitar
            </button>
          </div>
        </li>
      </ul>

      <div v-if="cartStore.giftEligible" class="rounded-lg border border-maroon/20 bg-maroon-tint p-4 text-sm">
        <label for="gift-sticker" class="font-medium text-neutral-900">Tu sticker de regalo</label>
        <p class="mt-1 text-neutral-600">Con tu compra de discos te llevás 1 sticker gratis. Elegí cuál.</p>
        <div class="mt-3 flex items-center gap-3">
          <img
            v-if="cartStore.activeGiftSticker"
            :src="cartStore.stickerOrderLines.find((line) => line.gift)?.thumb"
            alt=""
            class="h-12 w-12 shrink-0 rounded bg-white object-contain"
          />
          <select
            id="gift-sticker"
            class="min-w-0 flex-1 rounded border border-neutral-300 bg-white px-3 py-2 text-sm focus:border-maroon focus:outline-none"
            :value="cartStore.giftSticker ?? ''"
            @change="cartStore.setGiftSticker(($event.target as HTMLSelectElement).value || null)"
          >
            <option value="">Elegí tu sticker gratis</option>
            <option
              v-for="sticker in STICKERS"
              :key="sticker.slug"
              :value="sticker.slug"
              :disabled="stickerStock.stockOf(sticker.slug) === 0"
            >
              {{ sticker.name }}{{ stickerStock.stockOf(sticker.slug) === 0 ? ' (agotado)' : '' }}
            </option>
          </select>
          <span class="shrink-0 font-medium text-maroon">Gratis</span>
        </div>
        <p v-if="!cartStore.giftSticker" class="mt-2 text-xs text-neutral-500">
          Si no elegís, te mandamos uno a nuestra elección.
        </p>
      </div>
      <p v-else-if="cartStore.stickers.length > 0" class="text-sm text-neutral-600">
        Sumá un disco a tu pedido y te llevás 1 sticker gratis.
        <RouterLink to="/catalogo" class="text-maroon underline">Ver catálogo</RouterLink>
      </p>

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
