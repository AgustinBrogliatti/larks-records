<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useCheckoutStore } from '@/stores/checkout'
import type { ShippingMethod } from '@/stores/checkout'
import { STORE_CONFIG } from '@/config/store'
import { reserveRecords } from '@/services/recordsService'
import { buildUnavailableMessage, findUnavailableRecordIds } from '@/services/availability'
import { createOrder } from '@/services/ordersService'
import { getCartWeightGrams, getShippingWeightTier } from '@/services/shipping'
import { quoteShipping } from '@/services/correoService'
import type { CorreoBranch, ShippingQuote } from '@/services/correoService'
import { PROVINCES, getProvinceName } from '@/config/provinces'
import BranchPicker from '@/components/BranchPicker.vue'

const router = useRouter()
const cartStore = useCartStore()
const checkoutStore = useCheckoutStore()

onMounted(() => {
  if (cartStore.items.length === 0) {
    router.replace('/carrito')
  }
})

interface ShippingOption {
  value: ShippingMethod
  label: string
  cost: number
  note: string
  // Texto extra sobre el precio (según el código postal) y si todavía se está calculando.
  priceNote?: string
  pending?: boolean
}

// El costo de envío depende del peso total del carrito (cuántos discos físicos
// hay, contando los dobles/triples como corresponde) — ver getShippingWeightTier.
const shippingWeightTier = computed(() => getShippingWeightTier(cartStore.items))

// Precio del envío según el código postal, cotizado con Correo Argentino. Si no hay cotización
// (todavía sin código postal, o Correo no responde) se usan las tarifas fijas de STORE_CONFIG.
const shippingQuote = ref<ShippingQuote | null>(null)
const isQuoting = ref(false)
const quoteFailed = ref(false)

function quotedNote(price: number | null | undefined): Pick<ShippingOption, 'priceNote' | 'pending'> {
  if (isQuoting.value) return { priceNote: 'Calculando el precio para tu código postal…', pending: true }
  if (price != null) return { priceNote: 'Precio calculado según tu código postal.' }
  if (quoteFailed.value) return { priceNote: 'Precio estimado.' }
  return { priceNote: 'El precio final se calcula con tu código postal.' }
}

const shippingOptions = computed<ShippingOption[]>(() => {
  const heavy = shippingWeightTier.value === 'heavy'
  const quoted = shippingQuote.value
  return [
    { value: 'pickup-la-plata', label: 'Retirar en La Plata', cost: 0, note: 'Zona Plaza Moreno' },
    {
      value: 'pickup-caba',
      label: 'Retirar en CABA (zona Retiro)',
      cost: 0,
      note: 'Av. Leandro Alem y Av. Córdoba, CABA. (Consultar disponibilidad)',
    },
    {
      value: 'branch',
      label: 'Envío a sucursal',
      cost: quoted?.branch ?? (heavy ? STORE_CONFIG.shippingToBranchHeavy : STORE_CONFIG.shippingToBranchLight),
      note: 'Por Correo Argentino: retirás en la sucursal de Correo Argentino que elijas. Entrega de 3 a 5 días hábiles.',
      ...quotedNote(quoted?.branch),
    },
    {
      value: 'home',
      label: 'Envío a domicilio',
      cost: quoted?.home ?? (heavy ? STORE_CONFIG.shippingToHomeHeavy : STORE_CONFIG.shippingToHomeLight),
      note: 'Por Correo Argentino. Entrega de 3 a 5 días hábiles.',
      ...quotedNote(quoted?.home),
    },
  ]
})

const shippingMethod = ref<ShippingMethod>('pickup-la-plata')
const selectedShipping = computed(
  () => shippingOptions.value.find((option) => option.value === shippingMethod.value) ?? shippingOptions.value[0],
)
const shippingCost = computed(() => selectedShipping.value.cost)
const total = computed(() => cartStore.subtotal + shippingCost.value)
const isHomeDelivery = computed(() => shippingMethod.value === 'home')
const isBranchDelivery = computed(() => shippingMethod.value === 'branch')
const requiresShippingDetails = computed(() => isHomeDelivery.value || isBranchDelivery.value)

const customerName = ref('')
const customerPhone = ref('')
const customerEmail = ref('')
const customerStreet = ref('')
const customerLocality = ref('')
const customerProvinceCode = ref('')
const customerProvince = computed(() => getProvinceName(customerProvinceCode.value))
const customerPostalCode = ref('')

// La sucursal sale del buscador de Correo Argentino. Si la lista no carga (o la persona no
// encuentra la suya) puede escribirla a mano, y en ese caso no hay código de sucursal.
const customerBranch = ref<CorreoBranch | null>(null)
const customerBranchManual = ref('')
const customerBranchName = computed(() =>
  customerBranch.value
    ? `${customerBranch.value.name} - ${customerBranch.value.address}, ${customerBranch.value.city}`
    : customerBranchManual.value.trim(),
)
const customerBranchCode = computed(() => customerBranch.value?.code ?? '')

// Las sucursales dependen de la provincia: si cambia, la elegida deja de valer.
watch(customerProvinceCode, () => {
  customerBranch.value = null
})

// Cotiza el envío apenas hay un código postal de 4 dígitos (y de nuevo si cambia el código postal o
// el peso del carrito). Mientras tanto se descarta la cotización anterior para no cobrar un precio viejo.
const QUOTE_DELAY_MS = 400
const postalDigits = computed(() => customerPostalCode.value.match(/\d{4}/)?.[0] ?? '')
const cartWeightGrams = computed(() => getCartWeightGrams(cartStore.items))
let quoteTimer: ReturnType<typeof setTimeout> | undefined
let quoteRequestId = 0

watch(
  [postalDigits, cartWeightGrams, requiresShippingDetails],
  ([postalCode, weightGrams, needsShipping]) => {
    clearTimeout(quoteTimer)
    const requestId = ++quoteRequestId
    shippingQuote.value = null
    isQuoting.value = false
    quoteFailed.value = false
    if (!needsShipping || postalCode === '') return

    isQuoting.value = true
    quoteTimer = setTimeout(async () => {
      try {
        const quote = await quoteShipping(postalCode, weightGrams)
        if (requestId === quoteRequestId) shippingQuote.value = quote
      } catch {
        // Sin cotización seguimos con las tarifas fijas: nunca se corta una compra por esto.
        if (requestId === quoteRequestId) quoteFailed.value = true
      } finally {
        if (requestId === quoteRequestId) isQuoting.value = false
      }
    }, QUOTE_DELAY_MS)
  },
  { immediate: true },
)

const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
const isEmailValid = computed(() => emailPattern.test(customerEmail.value.trim()))

const canConfirm = computed(
  () =>
    !(requiresShippingDetails.value && isQuoting.value) &&
    customerName.value.trim().length > 0 &&
    customerPhone.value.trim().length > 0 &&
    isEmailValid.value &&
    (!requiresShippingDetails.value ||
      (customerLocality.value.trim().length > 0 &&
        customerProvince.value.trim().length > 0 &&
        customerPostalCode.value.trim().length > 0 &&
        (!isHomeDelivery.value || customerStreet.value.trim().length > 0) &&
        (!isBranchDelivery.value || customerBranchName.value.trim().length > 0))),
)

const copiedField = ref<string | null>(null)

function fallbackCopy(text: string): boolean {
  const textarea = document.createElement('textarea')
  textarea.value = text
  textarea.style.position = 'fixed'
  textarea.style.opacity = '0'
  document.body.appendChild(textarea)
  textarea.focus()
  textarea.select()
  const success = document.execCommand('copy')
  document.body.removeChild(textarea)
  return success
}

async function copy(text: string, field: string) {
  let copied = false
  try {
    await navigator.clipboard.writeText(text)
    copied = true
  } catch {
    copied = fallbackCopy(text)
  }
  if (!copied) return
  copiedField.value = field
  setTimeout(() => {
    if (copiedField.value === field) copiedField.value = null
  }, 1500)
}

function buildWhatsAppMessage(): string {
  const lines = cartStore.items.map(
    (item) =>
      `- ${item.quantity}x ${item.record.artist} - ${item.record.album} ($${item.record.price.toLocaleString('es-AR')} c/u)`,
  )
  return [
    'Hola! Quiero enviar el comprobante de mi compra en Larks Records.',
    '',
    `Nombre: ${customerName.value}`,
    `Teléfono: ${customerPhone.value}`,
    `Email: ${customerEmail.value}`,
    ...(requiresShippingDetails.value
      ? [
          ...(isHomeDelivery.value ? [`Calle: ${customerStreet.value}`] : []),
          `Localidad: ${customerLocality.value}`,
          `Provincia: ${customerProvince.value}`,
          `Código postal: ${customerPostalCode.value}`,
          ...(isBranchDelivery.value
            ? [
                `Sucursal de Correo Argentino: ${customerBranchName.value}${customerBranchCode.value ? ` (cód. ${customerBranchCode.value})` : ''}`,
              ]
            : []),
        ]
      : []),
    '',
    'Pedido:',
    ...lines,
    '',
    `Subtotal: $ ${cartStore.subtotal.toLocaleString('es-AR')}`,
    `${selectedShipping.value.label}: $ ${shippingCost.value.toLocaleString('es-AR')}`,
    `Total: $ ${total.value.toLocaleString('es-AR')}`,
  ].join('\n')
}

const isReserving = ref(false)
const reservationError = ref<string | null>(null)

// Saca del carrito los discos que ya no están disponibles, pero se queda en
// el checkout mostrando el error acá mismo — no manda a ningún lado sin que
// la persona llegue a leerlo. Ella decide después si va al carrito o al
// catálogo. Nunca reserva nada acá — eso solo pasa cuando TODO el pedido
// está disponible.
function handleUnavailable(unavailableIds: Set<number>) {
  const names = cartStore.items
    .filter((item) => unavailableIds.has(item.record.id))
    .map((item) => `${item.record.artist} - ${item.record.album}`)
  for (const id of unavailableIds) {
    cartStore.removeItem(id)
  }
  reservationError.value = buildUnavailableMessage(names, cartStore.items.length > 0)
}

async function confirmOrder() {
  if (!canConfirm.value || isReserving.value || cartStore.items.length === 0) return

  reservationError.value = null
  isReserving.value = true

  try {
    const unavailableIds = await findUnavailableRecordIds(cartStore.items)
    if (unavailableIds.size > 0) {
      handleUnavailable(unavailableIds)
      return
    }

    const ids = cartStore.items.map((item) => item.record.id)
    const results = await reserveRecords(ids)
    const stillUnavailable = new Set(results.filter((result) => !result.reserved).map((result) => result.id))
    if (stillUnavailable.size > 0) {
      handleUnavailable(stillUnavailable)
      return
    }

    try {
      await createOrder(
        {
          name: customerName.value,
          phone: customerPhone.value,
          email: customerEmail.value,
          street: customerStreet.value,
          locality: customerLocality.value,
          province: customerProvince.value,
          postalCode: customerPostalCode.value,
          branchName: customerBranchName.value,
          branchCode: customerBranchCode.value,
        },
        { method: shippingMethod.value, label: selectedShipping.value.label, cost: shippingCost.value },
        cartStore.items.map((item) => ({
          recordId: item.record.id,
          artist: item.record.artist,
          album: item.record.album,
          unitPrice: item.record.price,
          quantity: item.quantity,
        })),
      )
    } catch (error) {
      // No bloquea la compra: el disco ya está reservado y el comprobante por
      // WhatsApp sigue siendo la confirmación real. Esto es solo el registro.
      console.error('No se pudo guardar el pedido en el registro de ventas', error)
    }

    const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(buildWhatsAppMessage())}`
    window.open(waUrl, '_blank', 'noopener,noreferrer')

    checkoutStore.placeOrder(cartStore.items, cartStore.subtotal, shippingMethod.value, selectedShipping.value.label, shippingCost.value, {
      name: customerName.value,
      phone: customerPhone.value,
      email: customerEmail.value,
      address: customerStreet.value,
      locality: customerLocality.value,
      province: customerProvince.value,
      postalCode: customerPostalCode.value,
      branchName: customerBranchName.value,
    })
    cartStore.clear()
    router.push('/gracias')
  } catch {
    reservationError.value = 'No pudimos confirmar tu pedido. Volvé a intentar en un momento o comunicante con nosotros.'
  } finally {
    isReserving.value = false
  }
}
</script>

<template>
  <div class="mx-auto max-w-3xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Finalizar compra</h1>

    <div class="flex flex-col gap-10">
      <section>
        <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Tus datos</h2>
        <div class="flex flex-col gap-3">
          <div>
            <label for="customer-name" class="mb-1 block text-xs text-neutral-500">Nombre y apellido</label>
            <input
              id="customer-name"
              v-model="customerName"
              type="text"
              placeholder="Tu nombre completo"
              class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
            />
          </div>
          <div>
            <label for="customer-phone" class="mb-1 block text-xs text-neutral-500">Teléfono / WhatsApp</label>
            <input
              id="customer-phone"
              v-model="customerPhone"
              type="tel"
              placeholder="Ej: 11 2852-5065"
              maxlength="25"
              class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
            />
          </div>
          <div>
            <label for="customer-email" class="mb-1 block text-xs text-neutral-500">Email</label>
            <input
              id="customer-email"
              v-model="customerEmail"
              type="email"
              placeholder="tu@email.com"
              class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
            />
            <p v-if="customerEmail.trim().length > 0 && !isEmailValid" class="mt-1 text-xs text-red-600">
              Ingresá un email válido.
            </p>
          </div>
          <div v-if="requiresShippingDetails" class="rounded border border-neutral-200 bg-neutral-50 p-4">
            <div class="grid gap-3 md:grid-cols-2">
              <div v-if="isHomeDelivery">
                <label for="customer-street" class="mb-1 block text-xs text-neutral-500">Calle</label>
                <input
                  id="customer-street"
                  v-model="customerStreet"
                  type="text"
                  placeholder="Ej: Calle 14 1234, 2° C"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
              <div>
                <label for="customer-locality" class="mb-1 block text-xs text-neutral-500">Localidad</label>
                <input
                  id="customer-locality"
                  v-model="customerLocality"
                  type="text"
                  placeholder="La Plata"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
              <div>
                <label for="customer-province" class="mb-1 block text-xs text-neutral-500">Provincia</label>
                <select
                  id="customer-province"
                  v-model="customerProvinceCode"
                  class="w-full rounded border border-neutral-300 bg-white px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                >
                  <option value="" disabled>Elegí tu provincia</option>
                  <option v-for="province in PROVINCES" :key="province.code" :value="province.code">
                    {{ province.name }}
                  </option>
                </select>
              </div>
              <div>
                <label for="customer-postal-code" class="mb-1 block text-xs text-neutral-500">Código postal</label>
                <input
                  id="customer-postal-code"
                  v-model="customerPostalCode"
                  type="text"
                  placeholder="1900"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
              <div v-if="isBranchDelivery" class="md:col-span-2">
                <BranchPicker
                  v-model="customerBranch"
                  v-model:manual-name="customerBranchManual"
                  :province-code="customerProvinceCode"
                  :postal-code="customerPostalCode"
                />
              </div>
            </div>
          </div>
        </div>
      </section>

      <section>
        <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Tu pedido</h2>
        <ul class="divide-y divide-neutral-200 border-y border-neutral-200">
          <li v-for="item in cartStore.items" :key="item.record.id" class="flex items-center justify-between gap-4 py-3 text-sm">
            <span>{{ item.quantity }}x {{ item.record.artist }} — {{ item.record.album }}</span>
            <span class="font-medium">$ {{ (item.record.price * item.quantity).toLocaleString('es-AR') }}</span>
          </li>
        </ul>
        <div class="mt-4">
          <p class="mb-2 text-xs font-medium uppercase tracking-wide text-neutral-500">Envío</p>
          <div class="flex flex-col gap-2">
            <label
              v-for="option in shippingOptions"
              :key="option.value"
              class="flex cursor-pointer flex-col gap-0.5 rounded border px-4 py-2.5 text-sm"
              :class="shippingMethod === option.value ? 'border-maroon bg-maroon-tint' : 'border-neutral-300'"
            >
              <span class="flex items-center justify-between">
                <span class="flex items-center gap-2">
                  <input v-model="shippingMethod" type="radio" name="shipping" :value="option.value" class="accent-maroon" />
                  {{ option.label }}
                </span>
                <span class="font-medium">
                  {{ option.pending ? 'Calculando…' : option.cost === 0 ? 'Gratis' : `$ ${option.cost.toLocaleString('es-AR')}` }}
                </span>
              </span>
              <span v-if="option.note" class="pl-6 text-xs text-neutral-500">{{ option.note }}</span>
              <span v-if="option.priceNote" class="pl-6 text-xs text-neutral-500">{{ option.priceNote }}</span>
            </label>
          </div>
        </div>

        <div class="mt-4 flex justify-between text-sm text-neutral-500">
          <span>Subtotal</span>
          <span>$ {{ cartStore.subtotal.toLocaleString('es-AR') }}</span>
        </div>
        <div class="mt-1 flex justify-between text-sm text-neutral-500">
          <span>Envío</span>
          <span>{{ shippingCost === 0 ? 'Gratis' : `$ ${shippingCost.toLocaleString('es-AR')}` }}</span>
        </div>
        <div class="mt-2 flex justify-between border-t border-neutral-200 pt-2 text-base">
          <span class="font-medium">Total a pagar</span>
          <span class="text-lg font-semibold text-maroon">$ {{ total.toLocaleString('es-AR') }}</span>
        </div>
      </section>

      <section class="rounded-lg bg-cream p-6 text-sm text-neutral-800">
        <h2 class="mb-1 text-sm font-bold uppercase tracking-wide text-neutral-900">DATOS PARA TRANSFERIR</h2>
        <p class="mb-4 leading-relaxed text-neutral-800">
          Realiza la transferencia por el total y envianos el comprobante por
          WhatsApp — esperá nuestra confirmación para coordinar el envío o el retiro.
        </p>

        <dl class="space-y-3 text-sm">
          <div class="flex items-center justify-between gap-3">
            <div>
              <dt class="text-sm font-semibold uppercase tracking-wide text-neutral-900">Alias</dt>
              <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.bankAlias }}</dd>
            </div>
            <button
              type="button"
              class="shrink-0 rounded border border-maroon px-3 py-1.5 text-xs font-semibold uppercase tracking-wide text-maroon hover:bg-maroon-tint"
              @click="copy(STORE_CONFIG.bankAlias, 'alias')"
            >
              {{ copiedField === 'alias' ? 'Copiado ✓' : 'Copiar' }}
            </button>
          </div>

          <div class="flex items-center justify-between gap-3">
            <div>
              <dt class="text-sm font-semibold uppercase tracking-wide text-neutral-900">CBU</dt>
              <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.CBU }}</dd>
            </div>
            <button
              type="button"
              class="shrink-0 rounded border border-maroon px-3 py-1.5 text-xs font-semibold uppercase tracking-wide text-maroon hover:bg-maroon-tint"
              @click="copy(STORE_CONFIG.CBU, 'CBU')"
            >
              {{ copiedField === 'CBU' ? 'Copiado ✓' : 'Copiar' }}
            </button>
          </div>

          <div>
            <dt class="text-sm font-semibold uppercase tracking-wide text-neutral-900">Titular</dt>
            <dd class="font-medium text-neutral-800">{{ STORE_CONFIG.bankAccountName }}</dd>
          </div>

          <div>
            <dt class="text-sm font-semibold uppercase tracking-wide text-neutral-900">CUIL</dt>
            <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.cuil }}</dd>
          </div>

          <div>
            <dt class="text-sm font-semibold uppercase tracking-wide text-neutral-900">Banco</dt>
            <dd class="font-medium text-neutral-800">{{ STORE_CONFIG.bankName }}</dd>
          </div>
        </dl>
      </section>

      <p class="rounded-lg border border-sky/40 bg-sky/10 p-4 text-sm leading-relaxed text-neutral-700">
        Estás a punto de finalizar la compra: el producto se reserva por 24hs. Si no completás el pago en ese
        tiempo, vuelve a estar disponible. Ante algún inconveniente, comunicate con nosotros por WhatsApp.
      </p>

      <div>
        <p v-if="reservationError" class="mb-3 rounded border border-red-300 bg-red-50 p-3 text-sm text-red-700">
          {{ reservationError }}
        </p>
        <div class="flex flex-col gap-3 sm:flex-row">
          <button
            type="button"
            class="flex-1 rounded px-6 py-3 text-sm font-semibold uppercase tracking-wide text-white disabled:cursor-not-allowed disabled:bg-neutral-300"
            :class="canConfirm && !isReserving ? 'bg-maroon hover:bg-maroon-dark' : ''"
            :disabled="!canConfirm || isReserving"
            @click="confirmOrder"
          >
            {{ isReserving ? 'Reservando...' : 'Enviar comprobante por WhatsApp' }}
          </button>
          <RouterLink
            to="/carrito"
            class="flex items-center justify-center rounded border border-neutral-300 px-6 py-3 text-sm font-semibold uppercase tracking-wide text-neutral-600 hover:border-maroon hover:text-maroon"
          >
            Volver al carrito
          </RouterLink>
        </div>
        <p v-if="!canConfirm" class="mt-2 text-xs text-neutral-500">
          Completá tu nombre, teléfono, email y los datos de envío{{ isBranchDelivery ? ' y la sucursal' : '' }} para continuar.
        </p>
      </div>
    </div>
  </div>
</template>
