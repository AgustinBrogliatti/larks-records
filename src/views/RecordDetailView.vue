<script setup lang="ts">
import { computed, onMounted, ref, watch, watchEffect } from 'vue'
import { useRouter } from 'vue-router'
import { HIDE_COMING_SOON, useRecordsStore } from '@/stores/records'
import { useCartStore } from '@/stores/cart'
import { useSiteStore } from '@/stores/site'
import { getFormatLabel, getStock, isLastUnit, isOnSale, isReserved, isSoldOut } from '@/types/record'
import type { VinylRecord } from '@/types/record'
import { STORE_CONFIG } from '@/config/store'
import { getCartWeightGrams } from '@/services/shipping'
import ShippingQuoter from '@/components/ShippingQuoter.vue'
import ZoomImage from '@/components/ZoomImage.vue'
import { applySeo } from '@/lib/seo'
import { getRecordPath } from '@/lib/slug'
import { getRecordJsonLd, getRecordSeoDescription, getRecordSeoTitle } from '@/lib/recordSeo'

const props = defineProps<{ slug: string }>()

const router = useRouter()
const recordsStore = useRecordsStore()
const cartStore = useCartStore()
const siteStore = useSiteStore()
const record = ref<VinylRecord | null>(null)
const notFound = ref(false)
const activeImage = ref(0)
const quantity = ref(1)
const justAdded = ref(false)
let hideToastTimeout: ReturnType<typeof setTimeout> | undefined

const soldOut = computed(() => (record.value ? isSoldOut(record.value) : false))
const reserved = computed(() => (record.value ? isReserved(record.value) : false))
const lastUnit = computed(() => (record.value ? isLastUnit(record.value) : false))
const onSale = computed(() => (record.value ? isOnSale(record.value) : false))
const isPreOrder = computed(() => record.value?.preOrder === true)
const isComingSoon = computed(() => record.value?.comingSoon === true)
// El tope es el stock total del disco, no lo que ya tengas en el carrito:
// tener el disco en tu carrito no lo deja "sin stock" para vos.
const maxAddable = computed(() => (record.value ? getStock(record.value) : 0))
// Peso para cotizar el envío de este disco (por la cantidad elegida); el envío del pedido completo se
// cotiza en el checkout.
const quoteWeightGrams = computed(() =>
  record.value ? getCartWeightGrams([{ record: record.value, quantity: Math.max(1, quantity.value) }]) : 800,
)

function addToCart() {
  if (!record.value || soldOut.value || reserved.value || siteStore.isClosed) return
  cartStore.addItem(record.value, quantity.value)
  justAdded.value = true
  clearTimeout(hideToastTimeout)
  hideToastTimeout = setTimeout(() => {
    justAdded.value = false
  }, 6000)
}

function consultBeforeBuying() {
  if (!record.value) return
  const message = [
    'Hola! Tengo una consulta antes de comprar este disco:',
    '',
    `${record.value.artist} - ${record.value.album} ($ ${record.value.price.toLocaleString('es-AR')})`,
  ].join('\n')
  const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`
  window.open(waUrl, '_blank', 'noopener,noreferrer')
}

function consultPreOrder() {
  if (!record.value) return
  const message = [
    'Hola! Quiero consultar disponibilidad para reservar este disco a pedido:',
    '',
    `${record.value.artist} - ${record.value.album} ($ ${record.value.price.toLocaleString('es-AR')})`,
    '',
    '¿Podés confirmarme si está disponible?',
  ].join('\n')
  const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`
  window.open(waUrl, '_blank', 'noopener,noreferrer')
}

function reserveComingSoon() {
  if (!record.value) return
  const message = [
    'Hola! Quiero reservar este disco que está por llegar:',
    '',
    `${record.value.artist} - ${record.value.album} ($ ${record.value.price.toLocaleString('es-AR')})`,
  ].join('\n')
  const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`
  window.open(waUrl, '_blank', 'noopener,noreferrer')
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
  const found = await recordsStore.getRecordBySlug(props.slug)
  // Mientras dure el ocultamiento, ni siquiera el link directo debe mostrar
  // la ficha de un "próximo ingreso" (ver HIDE_COMING_SOON en stores/records.ts).
  const hidden = HIDE_COMING_SOON && found?.comingSoon === true
  record.value = hidden ? null : (found ?? null)
  notFound.value = !found || hidden
  quantity.value = Math.min(1, maxAddable.value)
  // Se muestra enseguida con lo que ya trae el listado y se completa con la descripción
  // y los datos de edición apenas llegan.
  if (found && !hidden && !found.detailLoaded) {
    const full = await recordsStore.loadRecordDetail(found.id)
    if (full && record.value?.id === full.id) record.value = full
  }
  // Link viejo con id (/discos/412): se pasa a la URL con nombre, que es la que debe indexar Google.
  if (record.value && props.slug !== getRecordPath(record.value).replace('/discos/', '')) {
    router.replace(getRecordPath(record.value))
  }
}

onMounted(loadRecord)
watch(() => props.slug, loadRecord)

// Título, descripción, canonical, Open Graph y datos de producto de cada disco.
watchEffect(() => {
  if (record.value) {
    applySeo({
      title: getRecordSeoTitle(record.value),
      description: getRecordSeoDescription(record.value),
      path: getRecordPath(record.value),
      image: record.value.images[0],
      type: 'product',
      jsonLd: getRecordJsonLd(record.value),
    })
  } else if (notFound.value) {
    applySeo({
      title: 'Disco no encontrado | Larks Records',
      description: 'No encontramos este disco en el catálogo de Larks Records.',
      path: '/catalogo',
      noindex: true,
    })
  }
})

const formatLabel = computed(() => (record.value ? getFormatLabel(record.value) : undefined))

const editionRows = computed(() => {
  if (!record.value) return []
  const details = record.value.editionDetails
  const rows: { label: string; value: string }[] = []

  if (details?.country) rows.push({ label: 'País', value: details.country })
  if (details?.editionYear) rows.push({ label: 'Año', value: String(details.editionYear) })
  if (details?.label) rows.push({ label: 'Sello', value: details.label })

  const formatParts: string[] = []
  if (formatLabel.value) formatParts.push(`Vinilo ${formatLabel.value.toLowerCase()}`)
  if (details?.isGatefold) formatParts.push('Gatefold')
  if (details?.vinylColor) formatParts.push(details.vinylColor)
  if (formatParts.length > 0) rows.push({ label: 'Formato', value: formatParts.join(' · ') })

  if (details?.specialEdition) rows.push({ label: 'Edición especial', value: details.specialEdition })
  if (record.value.genre) rows.push({ label: 'Género', value: record.value.genre })
  if (record.value.subgenres?.length) rows.push({ label: 'Subgéneros', value: record.value.subgenres.join(', ') })
  if (record.value.year) rows.push({ label: 'Lanzamiento', value: String(record.value.year) })
  if (details?.barcode) rows.push({ label: 'Código de barras', value: details.barcode })
  if (details?.extras?.length) rows.push({ label: 'Incluye', value: details.extras.join(', ') })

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
      <div class="min-w-0">
        <ZoomImage :src="record.images[activeImage]" :alt="`${record.artist} - ${record.album}`" />
        <div v-if="record.images.length > 1" class="mt-3 flex flex-wrap gap-3">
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

      <div class="min-w-0">
        <p class="text-sm uppercase tracking-wide text-neutral-500">{{ record.artist }}</p>
        <div class="mt-1 flex flex-wrap items-center gap-3">
          <h1 class="text-2xl font-semibold">{{ record.album }}</h1>
          <span
            v-if="record.condition === 'Nuevo'"
            class="rounded-full border border-maroon/20 bg-maroon/10 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-maroon"
          >
            Nuevo
          </span>
          <span
            v-else-if="record.condition === 'Usado'"
            class="rounded-full border border-neutral-300 bg-neutral-100 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-neutral-600"
          >
            Usado{{ record.conditionGrade ? ` · ${record.conditionGrade}` : '' }}
          </span>
          <span
            v-if="isPreOrder"
            class="rounded-full border border-maroon/20 bg-maroon/10 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-maroon"
          >
            A pedido
          </span>
          <span
            v-if="isComingSoon"
            class="rounded-full border border-maroon/20 bg-maroon/10 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-maroon"
          >
            Próximo ingreso
          </span>
          <span
            v-if="formatLabel"
            class="rounded-full border border-neutral-300 bg-neutral-100 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-neutral-600"
          >
            {{ formatLabel }}
          </span>
        </div>
        <p class="mt-4 flex items-baseline gap-3">
          <span v-if="onSale" class="text-base text-neutral-400 line-through">
            $ {{ record.originalPrice!.toLocaleString('es-AR') }}
          </span>
          <span
            class="text-xl font-semibold"
            :class="onSale ? 'rounded-lg bg-maroon px-2 py-0.5 text-white' : 'text-maroon'"
          >
            $ {{ record.price.toLocaleString('es-AR') }}
          </span>
        </p>
        <p class="mt-2 text-sm text-neutral-500">Con Transferencia o Efectivo</p>

        <div v-if="isPreOrder" class="mt-6">
          <button
            type="button"
            class="rounded bg-maroon px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark"
            @click="consultPreOrder"
          >
            Encargar por WhatsApp
          </button>
          <p class="mt-3 text-sm text-neutral-500">
            Este disco es a pedido: no está en stock. Se reserva con una
            seña y demora aproximadamente 15 días hábiles en llegar. Precio referencial sujeto a tipo de cambio.
          </p>
        </div>
        <div v-else-if="isComingSoon" class="mt-6">
          <button
            type="button"
            class="rounded bg-maroon px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark"
            @click="reserveComingSoon"
          >
            Reservar por WhatsApp
          </button>
          <p class="mt-3 text-sm text-neutral-500">
            Ya lo conseguimos y está en camino. Todavía no se puede comprar directo — reservalo por WhatsApp y te avisamos apenas llega.
          </p>
        </div>
        <p v-else-if="soldOut" class="mt-6 inline-block rounded bg-neutral-200 px-4 py-2 text-sm font-semibold uppercase tracking-wide text-neutral-500">
          Vendido
        </p>
        <div v-else-if="reserved" class="mt-6">
          <p class="inline-block rounded bg-neutral-200 px-4 py-2 text-sm font-semibold uppercase tracking-wide text-neutral-500">
            Reservado
          </p>
          <p class="mt-3 text-sm text-neutral-500">
            Alguien más está finalizando la compra de este disco. Si no se confirma, vuelve a estar disponible en poco tiempo.
          </p>
        </div>
        <div v-else class="mt-6">
          <p v-if="lastUnit" class="mb-3 flex items-center gap-2 text-sm font-medium text-maroon">
            <span class="h-1.5 w-1.5 rounded-full bg-cream" />
            Última unidad disponible — copia única, sin reposición garantizada.
          </p>
          <div class="flex items-stretch gap-3">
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
              class="flex-1 rounded bg-maroon px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark disabled:cursor-not-allowed disabled:bg-neutral-300 disabled:hover:bg-neutral-300"
              :disabled="siteStore.isClosed"
              @click="addToCart"
            >
              {{ siteStore.isClosed ? 'Compras pausadas' : 'Agregar al carrito' }}
            </button>
          </div>
          <p class="mt-3 text-sm text-neutral-500">
            Con tu compra te llevás 1 <RouterLink to="/stickers" class="text-maroon underline hover:text-maroon-dark">sticker</RouterLink> gratis a elección.
          </p>
          <p class="mt-1 text-sm text-neutral-500">
            ¿Dudas antes de comprar?
            <button type="button" class="text-maroon underline hover:text-maroon-dark" @click="consultBeforeBuying">
              Consultanos por WhatsApp
            </button>
          </p>
        </div>

        <ShippingQuoter v-if="!isPreOrder && !isComingSoon && !soldOut" class="mt-6" :weight-grams="quoteWeightGrams" compact />

        <p class="mt-6 leading-relaxed text-neutral-700">{{ record.description }}</p>

        <div v-if="editionRows.length || record.editionDetails?.discogsUrl" class="mt-8 border-t border-neutral-200 pt-6">
          <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Detalles de la edición</h2>
          <dl class="space-y-2 text-sm">
            <div v-for="row in editionRows" :key="row.label" class="flex justify-between gap-4 border-b border-neutral-100 py-1.5">
              <dt class="text-neutral-500">{{ row.label }}</dt>
              <dd class="text-right font-medium">{{ row.value }}</dd>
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

        <RouterLink :to="isPreOrder ? '/a-pedido' : '/catalogo'" class="mt-8 inline-block text-sm underline">
          ← Volver al catálogo{{ isPreOrder ? ' a pedido' : '' }}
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
