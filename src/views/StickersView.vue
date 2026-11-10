<script setup lang="ts">
import { computed, onBeforeUnmount, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useSiteStore } from '@/stores/site'
import { useStickerStockStore } from '@/stores/stickerStock'
import { STICKERS, STICKER_OVERVIEW_IMAGE, STICKER_PRICE, getSticker } from '@/data/stickers'

const router = useRouter()
const cartStore = useCartStore()
const siteStore = useSiteStore()
const stickerStock = useStickerStockStore()

// Se vuelve a leer el stock cada vez que se abre la página, para no mostrar números viejos.
onMounted(() => stickerStock.fetch())

// Vacío = todavía no eligió diseño: la foto principal muestra todos los stickers juntos.
const selectedSlug = ref('')
const quantity = ref(1)
const justAdded = ref<string | null>(null)
let hideToastTimeout: ReturnType<typeof setTimeout> | undefined

const selected = computed(() => (selectedSlug.value ? getSticker(selectedSlug.value) : undefined))
const mainImage = computed(() => selected.value?.image ?? STICKER_OVERVIEW_IMAGE)
const mainAlt = computed(() => (selected.value ? `Sticker ${selected.value.name}` : 'Todos los diseños de stickers'))
const total = computed(() => quantity.value * STICKER_PRICE)
// Como con los discos, tener stickers en el carrito no baja lo que se puede sumar acá: el tope lo pone el stock.
const selectedStock = computed(() => (selected.value ? stickerStock.stockOf(selected.value.slug) : 0))
const maxQuantity = computed(() => Math.max(selectedStock.value, 1))
const availableCount = computed(() => STICKERS.filter((sticker) => stickerStock.stockOf(sticker.slug) > 0).length)

function select(slug: string) {
  selectedSlug.value = slug
  quantity.value = Math.min(quantity.value, maxQuantity.value)
}

function addToCart() {
  if (!selected.value || selectedStock.value === 0 || siteStore.isClosed) return
  cartStore.addSticker(selected.value.slug, quantity.value)
  justAdded.value = selected.value.name
  quantity.value = 1
  clearTimeout(hideToastTimeout)
  hideToastTimeout = setTimeout(() => {
    justAdded.value = null
  }, 6000)
}

function goToCart() {
  justAdded.value = null
  router.push('/carrito')
}

onBeforeUnmount(() => clearTimeout(hideToastTimeout))
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <div class="grid gap-10 md:grid-cols-2">
      <div class="min-w-0">
        <div class="flex aspect-square w-full items-center justify-center overflow-hidden rounded bg-neutral-100">
          <img
            :src="mainImage"
            :alt="mainAlt"
            class="h-full w-full"
            :class="selected ? 'object-contain' : 'object-cover'"
          />
        </div>
        <p v-if="selected" class="mt-2 text-center text-sm text-neutral-500">{{ selected.name }}</p>

        <!-- En celular las miniaturas van en una sola fila deslizable, así el selector queda a mano. -->
        <div class="mt-3 flex gap-3 overflow-x-auto pb-2 md:flex-wrap md:overflow-visible md:pb-0">
          <button
            type="button"
            class="h-16 w-16 shrink-0 overflow-hidden rounded border"
            :class="!selected ? 'border-maroon' : 'border-neutral-200'"
            aria-label="Ver todos los diseños"
            @click="select('')"
          >
            <img :src="STICKER_OVERVIEW_IMAGE" alt="Todos los diseños" class="h-full w-full object-cover" />
          </button>
          <button
            v-for="sticker in STICKERS"
            :key="sticker.slug"
            type="button"
            class="h-16 w-16 shrink-0 overflow-hidden rounded border bg-neutral-100"
            :class="sticker.slug === selectedSlug ? 'border-maroon' : 'border-neutral-200'"
            :aria-label="sticker.name"
            :aria-pressed="sticker.slug === selectedSlug"
            :title="sticker.name"
            @click="select(sticker.slug)"
          >
            <img :src="sticker.thumb" :alt="sticker.name" loading="lazy" decoding="async" class="h-full w-full object-contain" />
          </button>
        </div>
      </div>

      <div class="min-w-0">
        <p class="text-sm uppercase tracking-wide text-neutral-500">Larks Records</p>
        <h1 class="mt-1 text-2xl font-semibold">Stickers</h1>
        <p class="mt-4 text-xl font-semibold text-maroon">$ {{ STICKER_PRICE.toLocaleString('es-AR') }} <span class="text-sm font-normal text-neutral-500">c/u</span></p>
        <p class="mt-2 text-sm text-neutral-500">Con Transferencia o Efectivo</p>

        <p class="mt-6 rounded-lg border border-maroon/20 bg-maroon-tint p-4 text-sm leading-relaxed text-neutral-800">
          <template v-if="cartStore.giftEligible">
            Tu pedido incluye <strong class="font-semibold">1 sticker gratis</strong>. Elegilo en el
            <RouterLink to="/carrito" class="text-maroon underline">carrito</RouterLink>.
          </template>
          <template v-else>
            Con cada compra de discos, <strong class="font-semibold">1 sticker gratis</strong> a elección.
            Si querés más, sumalos acá.
          </template>
        </p>

        <div class="mt-6">
          <label for="sticker-select" class="mb-1 block text-xs text-neutral-500">Diseño ({{ availableCount }} disponibles)</label>
          <select
            id="sticker-select"
            v-model="selectedSlug"
            @change="select(selectedSlug)"
            class="w-full rounded border border-neutral-300 bg-white px-3 py-2 text-sm focus:border-maroon focus:outline-none"
          >
            <option value="">Elegí un diseño</option>
            <option v-for="sticker in STICKERS" :key="sticker.slug" :value="sticker.slug" :disabled="stickerStock.stockOf(sticker.slug) === 0">
              {{ sticker.name }}{{ stickerStock.stockOf(sticker.slug) === 0 ? ' (agotado)' : '' }}
            </option>
          </select>
        </div>

        <p v-if="selected" class="mt-2 text-xs text-neutral-500">
          {{ selectedStock === 0 ? 'Agotado' : selectedStock === 1 ? 'Queda 1 unidad' : `Quedan ${selectedStock} unidades` }}
        </p>

        <div class="mt-4 flex items-stretch gap-3">
          <div class="flex items-center rounded border border-neutral-300">
            <button
              type="button"
              class="px-3 py-2 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
              aria-label="Restar cantidad"
              :disabled="quantity <= 1"
              @click="quantity = Math.max(1, quantity - 1)"
            >
              −
            </button>
            <span class="min-w-[2ch] text-center text-sm">{{ quantity }}</span>
            <button
              type="button"
              class="px-3 py-2 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
              aria-label="Sumar cantidad"
              :disabled="quantity >= maxQuantity"
              @click="quantity = Math.min(maxQuantity, quantity + 1)"
            >
              +
            </button>
          </div>
          <button
            type="button"
            class="flex-1 rounded bg-maroon px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark disabled:cursor-not-allowed disabled:bg-neutral-300 disabled:hover:bg-neutral-300"
            :disabled="!selected || selectedStock === 0 || siteStore.isClosed"
            @click="addToCart"
          >
            {{ siteStore.isClosed ? 'Compras pausadas' : selected && selectedStock === 0 ? 'Agotado' : selected ? `Agregar al carrito · $ ${total.toLocaleString('es-AR')}` : 'Elegí un diseño' }}
          </button>
        </div>

        <p class="mt-6 leading-relaxed text-neutral-700">
          Stickers de bandas y tapas de discos. Elegí el diseño en la lista o tocá
          cualquiera de las miniaturas para verlo. Podés sumar los que quieras, repetidos o distintos.
        </p>
      </div>
    </div>

    <div
      v-if="justAdded"
      class="fixed inset-x-4 bottom-4 z-50 mx-auto max-w-sm rounded-lg border border-neutral-200 bg-white p-4 shadow-lg sm:right-4 sm:left-auto"
    >
      <p class="text-sm font-medium">Agregaste el sticker "{{ justAdded }}" al carrito.</p>
      <div class="mt-3 flex gap-2">
        <button
          type="button"
          class="flex-1 rounded border border-neutral-300 px-3 py-2 text-xs font-semibold uppercase tracking-wide text-neutral-600 hover:border-maroon hover:text-maroon"
          @click="justAdded = null"
        >
          Seguir eligiendo
        </button>
        <button
          type="button"
          class="flex-1 rounded bg-maroon px-3 py-2 text-xs font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark"
          @click="goToCart"
        >
          Ir al carrito
        </button>
      </div>
    </div>
  </div>
</template>
