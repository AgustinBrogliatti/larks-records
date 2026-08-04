<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useRecordsStore } from '@/stores/records'
import { useCartStore } from '@/stores/cart'
import { getStock, isSoldOut } from '@/types/record'
import type { VinylRecord } from '@/types/record'

const props = defineProps<{ id: number }>()

const router = useRouter()
const recordsStore = useRecordsStore()
const cartStore = useCartStore()
const record = ref<VinylRecord | null>(null)
const notFound = ref(false)
const activeImage = ref(0)
const quantity = ref(1)
const justAdded = ref(false)
let hideToastTimeout: ReturnType<typeof setTimeout> | undefined

const soldOut = computed(() => (record.value ? isSoldOut(record.value) : false))
const inCartQuantity = computed(() => {
  if (!record.value) return 0
  return cartStore.items.find((item) => item.record.id === record.value?.id)?.quantity ?? 0
})
const maxAddable = computed(() => {
  if (!record.value) return 0
  return Math.max(0, getStock(record.value) - inCartQuantity.value)
})
const canAddToCart = computed(() => maxAddable.value > 0)

function addToCart() {
  if (!record.value || !canAddToCart.value) return
  cartStore.addItem(record.value, quantity.value)
  justAdded.value = true
  clearTimeout(hideToastTimeout)
  hideToastTimeout = setTimeout(() => {
    justAdded.value = false
  }, 6000)
}

function goToCatalog() {
  justAdded.value = false
  router.push('/catalogo')
}

function goToCart() {
  justAdded.value = false
  router.push('/carrito')
}

async function loadRecord() {
  notFound.value = false
  activeImage.value = 0
  quantity.value = 1
  if (!recordsStore.hasLoaded) {
    await recordsStore.fetchRecords()
  }
  const found = await recordsStore.getRecord(props.id)
  record.value = found ?? null
  notFound.value = !found
  quantity.value = Math.min(1, maxAddable.value)
}

onMounted(loadRecord)
watch(() => props.id, loadRecord)

const editionRows = computed(() => {
  const details = record.value?.editionDetails
  if (!details) return []
  const rows: { label: string; value: string }[] = []
  if (details.editionYear) rows.push({ label: 'Año de edición', value: String(details.editionYear) })
  if (details.label) rows.push({ label: 'Sello', value: details.label })
  if (details.vinylColor) rows.push({ label: 'Color de vinilo', value: details.vinylColor })
  if (details.isDouble) rows.push({ label: 'Formato', value: 'Vinilo doble' })
  if (details.isGatefold) rows.push({ label: 'Sobre', value: 'Gatefold' })
  if (details.specialEdition) rows.push({ label: 'Edición', value: details.specialEdition })
  if (details.barcode) rows.push({ label: 'Código de barras', value: details.barcode })
  return rows
})
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando...</p>
    <p v-else-if="notFound" class="text-neutral-600">
      No encontramos este disco.
      <RouterLink to="/catalogo" class="underline">Volver al catálogo</RouterLink>
    </p>

    <div v-else-if="record" class="grid gap-10 md:grid-cols-2">
      <div>
        <img
          :src="record.images[activeImage]"
          :alt="`${record.artist} - ${record.album}`"
          class="aspect-square w-full rounded object-cover"
        />
        <div v-if="record.images.length > 1" class="mt-3 flex gap-3">
          <button
            v-for="(image, index) in record.images"
            :key="image"
            type="button"
            class="h-16 w-16 overflow-hidden rounded border"
            :class="index === activeImage ? 'border-maroon' : 'border-neutral-200'"
            @click="activeImage = index"
          >
            <img :src="image" :alt="`${record.artist} - ${record.album} ${index + 1}`" class="h-full w-full object-cover" />
          </button>
        </div>
      </div>

      <div>
        <p class="text-sm uppercase tracking-wide text-neutral-500">{{ record.artist }}</p>
        <h1 class="mt-1 text-2xl font-semibold">{{ record.album }}</h1>
        <p class="mt-4 text-xl font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>

        <p v-if="soldOut" class="mt-6 inline-block rounded bg-neutral-200 px-4 py-2 text-sm font-semibold uppercase tracking-wide text-neutral-500">
          Vendido
        </p>
        <div v-else class="mt-6 flex items-stretch gap-3">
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
              :disabled="quantity >= maxAddable"
              @click="quantity = Math.min(maxAddable, quantity + 1)"
            >
              +
            </button>
          </div>
          <button
            type="button"
            class="flex-1 rounded px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white disabled:cursor-not-allowed disabled:bg-neutral-300"
            :class="canAddToCart ? 'bg-maroon hover:bg-maroon-dark' : ''"
            :disabled="!canAddToCart"
            @click="addToCart"
          >
            {{ canAddToCart ? 'Agregar al carrito' : 'Sin stock disponible' }}
          </button>
        </div>
        
        <p class="mt-6 leading-relaxed text-neutral-700">{{ record.description }}</p>

        <div v-if="editionRows.length || record.editionDetails?.extras?.length || record.editionDetails?.discogsUrl" class="mt-8 border-t border-neutral-200 pt-6">
          <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Detalles de la edición</h2>
          <dl class="space-y-2 text-sm">
            <div v-for="row in editionRows" :key="row.label" class="flex justify-between gap-4 border-b border-neutral-100 py-1.5">
              <dt class="text-neutral-500">{{ row.label }}</dt>
              <dd class="text-right font-medium">{{ row.value }}</dd>
            </div>
            <div
              v-if="record.editionDetails?.extras?.length"
              class="flex justify-between gap-4 border-b border-neutral-100 py-1.5"
            >
              <dt class="text-neutral-500">Incluye</dt>
              <dd class="text-right font-medium">{{ record.editionDetails.extras.join(', ') }}</dd>
            </div>
          </dl>
          <a
            v-if="record.editionDetails?.discogsUrl"
            :href="record.editionDetails.discogsUrl"
            target="_blank"
            rel="noopener noreferrer"
            class="mt-3 inline-block text-sm text-maroon underline"
          >
            Ver en Discogs ↗
          </a>
        </div>

        <RouterLink to="/catalogo" class="mt-8 inline-block text-sm underline">
          ← Volver al catálogo
        </RouterLink>
      </div>
    </div>

    <div
      v-if="justAdded"
      class="fixed inset-x-4 bottom-4 z-50 mx-auto max-w-sm rounded-lg border border-neutral-200 bg-white p-4 shadow-lg sm:right-4 sm:left-auto"
    >
      <p class="text-sm font-medium">Agregaste "{{ record?.album }}" al carrito.</p>
      <div class="mt-3 flex gap-2">
        <button
          type="button"
          class="flex-1 rounded border border-neutral-300 px-3 py-2 text-xs font-semibold uppercase tracking-wide text-neutral-600 hover:border-maroon hover:text-maroon"
          @click="goToCatalog"
        >
          Seguir comprando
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
