<script setup lang="ts">
import { computed, onBeforeUnmount, ref, watch } from 'vue'
import { STORE_CONFIG } from '@/config/store'
import { quoteShipping } from '@/services/correoService'
import type { ShippingQuote } from '@/services/correoService'
import { isHeavyWeight } from '@/services/shipping'

// Cotizador de envío por código postal, sin pasar por el checkout. Usa la misma cotización de Correo
// Argentino que el checkout (mismo precio): si Correo no responde, muestra la tarifa fija como estimada.
const props = defineProps<{ weightGrams: number; compact?: boolean }>()

const STORAGE_KEY = 'larks.postalCode'
const QUOTE_DELAY_MS = 400

function savedPostalCode(): string {
  try {
    return localStorage.getItem(STORAGE_KEY)?.match(/^\d{4}$/)?.[0] ?? ''
  } catch {
    return ''
  }
}

const typed = ref(savedPostalCode())
const quote = ref<ShippingQuote | null>(null)
const loading = ref(false)
const failed = ref(false)
let timer: ReturnType<typeof setTimeout> | undefined
let requestId = 0

const postalCode = computed(() => typed.value.match(/^\d{4}$/)?.[0] ?? '')
const showFormatHint = computed(() => typed.value.length > 0 && typed.value.length < 4)

function onInput(event: Event) {
  typed.value = (event.target as HTMLInputElement).value.replace(/\D/g, '').slice(0, 4)
}

watch(
  [postalCode, () => props.weightGrams],
  ([code, weight]) => {
    clearTimeout(timer)
    const id = ++requestId
    quote.value = null
    failed.value = false
    loading.value = false
    if (!code) return
    try {
      localStorage.setItem(STORAGE_KEY, code)
    } catch {
      // Sin almacenamiento no pasa nada: solo no recuerda el código.
    }
    loading.value = true
    timer = setTimeout(async () => {
      try {
        const result = await quoteShipping(code, weight)
        if (id === requestId) quote.value = result
      } catch {
        if (id === requestId) failed.value = true
      } finally {
        if (id === requestId) loading.value = false
      }
    }, QUOTE_DELAY_MS)
  },
  { immediate: true },
)

onBeforeUnmount(() => clearTimeout(timer))

const heavy = computed(() => isHeavyWeight(props.weightGrams))
const fallback = computed(() => ({
  branch: heavy.value ? STORE_CONFIG.shippingToBranchHeavy : STORE_CONFIG.shippingToBranchLight,
  home: heavy.value ? STORE_CONFIG.shippingToHomeHeavy : STORE_CONFIG.shippingToHomeLight,
}))

interface Row {
  label: string
  price: number | null
  estimated: boolean
}

const rows = computed<Row[]>(() => {
  if (!postalCode.value || loading.value) return []
  if (failed.value) {
    return [
      { label: 'A sucursal de Correo Argentino', price: fallback.value.branch, estimated: true },
      { label: 'A domicilio', price: fallback.value.home, estimated: true },
    ]
  }
  if (!quote.value) return []
  return [
    { label: 'A sucursal de Correo Argentino', price: quote.value.branch, estimated: false },
    { label: 'A domicilio', price: quote.value.home, estimated: false },
  ]
})

const money = (value: number) => `$ ${value.toLocaleString('es-AR')}`
</script>

<template>
  <div class="rounded border border-neutral-200 p-4" :class="compact ? 'text-sm' : ''">
    <p class="text-sm font-semibold uppercase tracking-wide text-neutral-600">Calculá tu envío</p>
    <div class="mt-3 flex items-center gap-3">
      <label for="quoter-postal-code" class="sr-only">Código postal</label>
      <input
        id="quoter-postal-code"
        :value="typed"
        type="text"
        inputmode="numeric"
        autocomplete="postal-code"
        maxlength="4"
        placeholder="Tu código postal"
        class="w-40 rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
        @input="onInput"
      />
      <span v-if="loading" class="text-sm text-neutral-500">Calculando...</span>
    </div>
    <p v-if="showFormatHint" class="mt-2 text-xs text-neutral-500">Ingresá los 4 dígitos de tu código postal.</p>

    <ul v-if="rows.length" class="mt-3 divide-y divide-neutral-100 text-sm">
      <li v-for="row in rows" :key="row.label" class="flex items-baseline justify-between gap-4 py-2">
        <span class="text-neutral-600">{{ row.label }}</span>
        <span v-if="row.price != null" class="font-semibold">
          {{ money(row.price) }}<span v-if="row.estimated" class="ml-1 text-xs font-normal text-neutral-500">estimado</span>
        </span>
        <span v-else class="text-xs text-neutral-500">No disponible para tu zona</span>
      </li>
    </ul>

    <p class="mt-3 text-xs leading-relaxed text-neutral-500">
      Envíos por Correo Argentino, 3 a 5 días hábiles. También podés retirar sin costo en La Plata (zona Plaza Moreno) o
      en CABA (Microcentro).
    </p>
  </div>
</template>
