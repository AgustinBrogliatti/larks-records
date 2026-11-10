<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useCheckoutStore } from '@/stores/checkout'
import { useSiteStore } from '@/stores/site'
import type { ShippingMethod } from '@/stores/checkout'
import { STORE_CONFIG } from '@/config/store'
import { reserveRecords } from '@/services/recordsService'
import { buildUnavailableMessage, findUnavailableRecordIds } from '@/services/availability'
import { createOrder } from '@/services/ordersService'
import { isStoreClosedError } from '@/services/siteService'
import { isStickerUnavailableError } from '@/services/stickersService'
import { useStickerStockStore } from '@/stores/stickerStock'
import { getCartWeightGrams, getShippingWeightTier } from '@/services/shipping'
import { quoteShipping } from '@/services/correoService'
import type { CorreoBranch, ShippingQuote } from '@/services/correoService'
import { PROVINCES, getProvinceName } from '@/config/provinces'
import BranchPicker from '@/components/BranchPicker.vue'
import CheckoutSummary from '@/components/CheckoutSummary.vue'

const router = useRouter()
const cartStore = useCartStore()
const checkoutStore = useCheckoutStore()
const siteStore = useSiteStore()
const stickerStock = useStickerStockStore()

onMounted(() => {
  if (cartStore.isEmpty) {
    router.replace('/carrito')
  }
})

// Quita un disco del pedido desde el resumen. Si era el último, no queda nada que comprar: volvemos al
// carrito. (Solo acá: cuando el carrito se vacía por falta de stock o al confirmar, el checkout sigue su curso.)
function removeFromOrder(recordId: number) {
  cartStore.removeItem(recordId)
  if (cartStore.isEmpty) router.replace('/carrito')
}

function removeStickerFromOrder(slug: string) {
  cartStore.removeSticker(slug)
  if (cartStore.isEmpty) router.replace('/carrito')
}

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
  if (isQuoting.value) return { pending: true }
  if (price != null) return {}
  if (quoteFailed.value) return { priceNote: 'Precio estimado.' }
  return { priceNote: 'Costo según tu código postal.' }
}

const shippingOptions = computed<ShippingOption[]>(() => {
  const heavy = shippingWeightTier.value === 'heavy'
  const quoted = shippingQuote.value
  return [
    { value: 'pickup-la-plata', label: 'Retirar en La Plata', cost: 0, note: 'Zona Plaza Moreno' },
    {
      value: 'pickup-caba',
      label: 'Retirar en CABA (Microcentro)',
      cost: 0,
      note: 'Av. Leandro Alem y Av. Córdoba, CABA. (Consultar disponibilidad)',
    },
    {
      value: 'branch',
      label: 'Envío a sucursal',
      cost: quoted?.branch ?? (heavy ? STORE_CONFIG.shippingToBranchHeavy : STORE_CONFIG.shippingToBranchLight),
      note: 'Retirás en sucursal de Correo Argentino. 3 a 5 días hábiles.',
      ...quotedNote(quoted?.branch),
    },
    {
      value: 'home',
      label: 'Envío a domicilio',
      cost: quoted?.home ?? (heavy ? STORE_CONFIG.shippingToHomeHeavy : STORE_CONFIG.shippingToHomeLight),
      note: 'Entrega por Correo Argentino. 3 a 5 días hábiles.',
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
// Teléfono: característica (sin 0) y número (sin 15) por separado, 10 dígitos en total (ej. 11 2345 6789).
const customerPhoneArea = ref('')
const customerPhoneNumber = ref('')
const onlyDigits = (value: string) => value.replace(/\D/g, '')
watch(customerPhoneArea, (value) => {
  if (onlyDigits(value) !== value) customerPhoneArea.value = onlyDigits(value)
})
watch(customerPhoneNumber, (value) => {
  if (onlyDigits(value) !== value) customerPhoneNumber.value = onlyDigits(value)
})
const isPhoneValid = computed(
  () =>
    /^[1-9]\d{1,3}$/.test(customerPhoneArea.value) &&
    /^\d{6,8}$/.test(customerPhoneNumber.value) &&
    customerPhoneArea.value.length + customerPhoneNumber.value.length === 10,
)
const showPhoneError = computed(
  () => (customerPhoneArea.value.length > 0 || customerPhoneNumber.value.length > 0) && !isPhoneValid.value,
)
const customerPhone = computed(() => `${customerPhoneArea.value} ${customerPhoneNumber.value}`.trim())
const customerEmail = ref('')
const customerStreetName = ref('')
const customerStreetNumber = ref('')
const customerStreetFloor = ref('')
const customerStreetApartment = ref('')
// El pedido guarda la dirección también en una sola línea legible: "Calle 54 1030, Piso 2 Depto C".
const customerStreet = computed(() => {
  const line = [customerStreetName.value.trim(), customerStreetNumber.value.trim()].filter(Boolean).join(' ')
  const floor = customerStreetFloor.value.trim()
  const apartment = customerStreetApartment.value.trim()
  const extra = [floor && `Piso ${floor}`, apartment && `Depto ${apartment}`].filter(Boolean).join(' ')
  return extra ? `${line}, ${extra}` : line
})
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

// A domicilio la localidad la escribe la persona; con sucursal es la de la sucursal elegida.
const orderLocality = computed(() =>
  isBranchDelivery.value ? (customerBranch.value?.city ?? '') : customerLocality.value.trim(),
)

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
    !siteStore.isClosed &&
    !(requiresShippingDetails.value && isQuoting.value) &&
    customerName.value.trim().length > 0 &&
    isPhoneValid.value &&
    isEmailValid.value &&
    (!requiresShippingDetails.value ||
      (customerProvinceCode.value !== '' &&
        postalDigits.value.length === 4 &&
        (!isHomeDelivery.value ||
          (customerLocality.value.trim().length > 0 &&
            customerStreetName.value.trim().length > 0 &&
            customerStreetNumber.value.trim().length > 0)) &&
        (!isBranchDelivery.value || customerBranchName.value.length > 0))),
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
  const lines = [
    ...cartStore.items.map(
      (item) =>
        `- ${item.quantity}x ${item.record.artist} - ${item.record.album} ($${item.record.price.toLocaleString('es-AR')} c/u)`,
    ),
    ...cartStore.stickerOrderLines.map((line) =>
      line.gift
        ? `- 1x Sticker ${line.name} (regalo)`
        : `- ${line.quantity}x Sticker ${line.name} ($${line.unitPrice.toLocaleString('es-AR')} c/u)`,
    ),
    ...(cartStore.giftEligible && !cartStore.activeGiftSticker ? ['- 1x Sticker de regalo (a elección de Larks)'] : []),
  ]
  return [
    'Hola! Quiero enviar el comprobante de mi compra en Larks Records.',
    '',
    `Nombre: ${customerName.value}`,
    `Teléfono: ${customerPhone.value}`,
    `Email: ${customerEmail.value}`,
    ...(requiresShippingDetails.value
      ? [
          ...(isHomeDelivery.value ? [`Calle: ${customerStreet.value}`, `Localidad: ${customerLocality.value.trim()}`] : []),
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

function stickerUnavailableMessage(names: string[]): string {
  const list = names.length > 0 ? `: ${names.join(', ')}` : ''
  return `Se agotaron stickers mientras completabas el pedido${list}. Ajustamos tu pedido — revisalo antes de continuar.`
}

async function confirmOrder() {
  if (!canConfirm.value || isReserving.value || cartStore.isEmpty) return

  reservationError.value = null
  isReserving.value = true

  try {
    // Stickers primero: si se agotó alguno se ajusta el carrito antes de reservar los discos.
    await stickerStock.fetch()
    const adjustedStickers = cartStore.clampStickersToStock()
    if (adjustedStickers.length > 0) {
      reservationError.value = stickerUnavailableMessage(adjustedStickers)
      if (cartStore.isEmpty) router.replace('/carrito')
      return
    }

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
          locality: orderLocality.value,
          province: customerProvince.value,
          postalCode: customerPostalCode.value,
          branchName: customerBranchName.value,
          branchCode: customerBranchCode.value,
          ...(requiresShippingDetails.value && {
            provinceCode: customerProvinceCode.value,
            streetName: isHomeDelivery.value ? customerStreetName.value.trim() : '',
            streetNumber: isHomeDelivery.value ? customerStreetNumber.value.trim() : '',
            streetFloor: isHomeDelivery.value ? customerStreetFloor.value.trim() : '',
            streetApartment: isHomeDelivery.value ? customerStreetApartment.value.trim() : '',
          }),
        },
        {
          method: shippingMethod.value,
          label: selectedShipping.value.label,
          cost: shippingCost.value,
          weightGrams: cartWeightGrams.value,
        },
        [
          ...cartStore.items.map((item) => ({
            recordId: item.record.id,
            artist: item.record.artist,
            album: item.record.album,
            unitPrice: item.record.price,
            quantity: item.quantity,
          })),
          // Los stickers van sin recordId: no son discos del catálogo, no hay stock que descontar.
          ...cartStore.stickerOrderLines.map((line) => ({
            recordId: null,
            artist: 'Sticker',
            album: line.gift ? `${line.name} (regalo)` : line.name,
            stickerSlug: line.slug,
            unitPrice: line.unitPrice,
            quantity: line.quantity,
          })),
          ...(cartStore.giftEligible && !cartStore.activeGiftSticker
            ? [{ recordId: null, artist: 'Sticker', album: 'Regalo a elección de Larks', unitPrice: 0, quantity: 1 }]
            : []),
        ],
      )
    } catch (error) {
      // Un pedido de solo stickers no reserva nada antes de llegar acá, así que acá es donde la base
      // rechaza el pedido si la tienda se pausó mientras completabas los datos.
      if (isStickerUnavailableError(error) || (cartStore.items.length === 0 && isStoreClosedError(error))) throw error
      // No bloquea la compra: el disco ya está reservado y el comprobante por
      // WhatsApp sigue siendo la confirmación real. Esto es solo el registro.
      console.error('No se pudo guardar el pedido en el registro de ventas', error)
    }

    const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(buildWhatsAppMessage())}`
    window.open(waUrl, '_blank', 'noopener,noreferrer')

    checkoutStore.placeOrder(cartStore.items, cartStore.stickerOrderLines, cartStore.subtotal, shippingMethod.value, selectedShipping.value.label, shippingCost.value, {
      name: customerName.value,
      phone: customerPhone.value,
      email: customerEmail.value,
      address: customerStreet.value,
      locality: orderLocality.value,
      province: customerProvince.value,
      postalCode: customerPostalCode.value,
      branchName: customerBranchName.value,
    })
    cartStore.clear()
    router.push('/gracias')
  } catch (error) {
    if (isStickerUnavailableError(error)) {
      // Se agotó entre el chequeo y la compra: se relee el stock y se ajusta el carrito.
      await stickerStock.fetch()
      reservationError.value = stickerUnavailableMessage(cartStore.clampStickersToStock())
    } else {
      // La tienda pudo cerrarse mientras completabas el pedido: la base rechaza la reserva.
      reservationError.value = isStoreClosedError(error)
        ? `Las compras se acaban de pausar. ${siteStore.detail}`
        : 'No pudimos confirmar tu pedido. Volvé a intentar en un momento o comunicante con nosotros.'
    }
  } finally {
    isReserving.value = false
  }
}
</script>

<template>
  <div class="mx-auto max-w-5xl px-6 pb-32 pt-12 lg:pb-12">
    <h1 class="mb-8 text-2xl font-semibold">Finalizar compra</h1>

    <!-- Resumen plegable: en celular va arriba; en pantalla grande queda a la derecha. -->
    <details class="group mb-8 lg:hidden">
      <summary
        class="flex cursor-pointer list-none items-center justify-between rounded-lg border border-neutral-200 bg-neutral-50/70 px-5 py-4 text-sm"
      >
        <span class="font-medium text-maroon">
          Resumen del pedido
          <span class="group-open:hidden" aria-hidden="true">▾</span>
          <span class="hidden group-open:inline" aria-hidden="true">▴</span>
        </span>
        <span class="text-lg font-semibold">$ {{ total.toLocaleString('es-AR') }}</span>
      </summary>
      <div class="mt-3">
        <CheckoutSummary
          :items="cartStore.items"
          :stickers="cartStore.stickerOrderLines"
          :unchosen-gift="cartStore.giftEligible && !cartStore.activeGiftSticker"
          :subtotal="cartStore.subtotal"
          :shipping-label="selectedShipping.label"
          :shipping-cost="shippingCost"
          :shipping-pending="!!selectedShipping.pending"
          :total="total"
          @remove="removeFromOrder"
          @remove-sticker="removeStickerFromOrder"
        />
      </div>
    </details>

    <div class="lg:grid lg:grid-cols-[minmax(0,1fr)_22rem] lg:items-start lg:gap-12">
      <div class="flex flex-col gap-10">
        <section>
          <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Contacto</h2>
          <div class="flex flex-col gap-3">
            <div>
              <label for="customer-name" class="mb-1 block text-xs text-neutral-500">Nombre y apellido</label>
              <input id="customer-name" v-model="customerName" type="text" placeholder="Tu nombre completo" class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none" />
            </div>
            <div>
              <div class="flex gap-3">
                <div class="w-28 shrink-0">
                  <label for="customer-phone-area" class="mb-1 block text-xs text-neutral-500">Característica</label>
                  <input
                    id="customer-phone-area"
                    v-model="customerPhoneArea"
                    type="tel"
                    inputmode="numeric"
                    maxlength="4"
                    placeholder="11"
                    class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                  />
                </div>
                <div class="min-w-0 flex-1">
                  <label for="customer-phone-number" class="mb-1 block text-xs text-neutral-500">Teléfono / WhatsApp</label>
                  <input
                    id="customer-phone-number"
                    v-model="customerPhoneNumber"
                    type="tel"
                    inputmode="numeric"
                    maxlength="8"
                    placeholder="23456789"
                    class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                  />
                </div>
              </div>
              <p class="mt-1 text-xs" :class="showPhoneError ? 'text-red-600' : 'text-neutral-500'">
                Característica sin 0 y número sin 15: entre los dos suman 10 dígitos (ej. 11 23456789).
              </p>
            </div>
            <div>
              <label for="customer-email" class="mb-1 block text-xs text-neutral-500">Email</label>
              <input id="customer-email" v-model="customerEmail" type="email" placeholder="tu@email.com" class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none" />
              <p v-if="customerEmail.trim().length > 0 && !isEmailValid" class="mt-1 text-xs text-red-600">
                Ingresá un email válido.
              </p>
            </div>
          </div>
        </section>

        <section>
          <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Cómo recibís tu pedido</h2>
          <div class="flex flex-col gap-2">
            <label
              v-for="option in shippingOptions"
              :key="option.value"
              class="flex cursor-pointer flex-col gap-0.5 rounded border px-4 py-2.5 text-sm"
              :class="shippingMethod === option.value ? 'border-maroon bg-maroon-tint' : 'border-neutral-300'"
            >
              <span class="flex items-center justify-between gap-3">
                <span class="flex items-center gap-2">
                  <input v-model="shippingMethod" type="radio" name="shipping" :value="option.value" class="accent-maroon" />
                  {{ option.label }}
                </span>
                <span class="shrink-0 font-medium">
                  {{ option.pending ? 'Calculando…' : option.cost === 0 ? 'Gratis' : `$ ${option.cost.toLocaleString('es-AR')}` }}
                </span>
              </span>
              <span v-if="option.note" class="pl-6 text-xs text-neutral-500">
                {{ [option.note, option.priceNote].filter(Boolean).join(' ') }}
              </span>
            </label>
          </div>
        </section>

        <section v-if="requiresShippingDetails">
          <h2 class="mb-3 text-sm font-semibold uppercase tracking-wide text-neutral-500">Datos de entrega</h2>
          <div class="grid gap-3 md:grid-cols-6">
            <div class="md:col-span-3">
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
            <div class="md:col-span-3">
              <label for="customer-postal-code" class="mb-1 block text-xs text-neutral-500">Código postal</label>
              <input
                id="customer-postal-code"
                v-model="customerPostalCode"
                type="text"
                inputmode="numeric"
                maxlength="8"
                placeholder="1900"
                class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
              />
            </div>

            <template v-if="isHomeDelivery">
              <div class="md:col-span-6">
                <label for="customer-locality" class="mb-1 block text-xs text-neutral-500">Localidad</label>
                <input id="customer-locality" v-model="customerLocality" type="text" placeholder="La Plata" class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none" />
              </div>
              <div class="md:col-span-4">
                <label for="customer-street-name" class="mb-1 block text-xs text-neutral-500">Calle</label>
                <input id="customer-street-name" v-model="customerStreetName" type="text" placeholder="Calle 54" class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none" />
              </div>
              <div class="md:col-span-2">
                <label for="customer-street-number" class="mb-1 block text-xs text-neutral-500">Número</label>
                <input
                  id="customer-street-number"
                  v-model="customerStreetNumber"
                  type="text"
                  inputmode="numeric"
                  placeholder="1030"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
              <div class="md:col-span-3">
                <label for="customer-street-floor" class="mb-1 block text-xs text-neutral-500">Piso (opcional)</label>
                <input
                  id="customer-street-floor"
                  v-model="customerStreetFloor"
                  type="text"
                  maxlength="4"
                  placeholder="2"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
              <div class="md:col-span-3">
                <label for="customer-street-apartment" class="mb-1 block text-xs text-neutral-500">
                  Departamento (opcional)
                </label>
                <input
                  id="customer-street-apartment"
                  v-model="customerStreetApartment"
                  type="text"
                  maxlength="4"
                  placeholder="C"
                  class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
                />
              </div>
            </template>

            <div v-else class="md:col-span-6">
              <BranchPicker
                v-model="customerBranch"
                v-model:manual-name="customerBranchManual"
                :province-code="customerProvinceCode"
                :postal-code="customerPostalCode"
              />
            </div>
          </div>
        </section>

      <section class="rounded-lg border border-maroon/20 bg-maroon-tint p-6 text-sm text-neutral-800">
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
              class="shrink-0 rounded border border-maroon px-3 py-1.5 text-xs font-semibold uppercase tracking-wide text-maroon hover:bg-white"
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
              class="shrink-0 rounded border border-maroon px-3 py-1.5 text-xs font-semibold uppercase tracking-wide text-maroon hover:bg-white"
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
          <RouterLink to="/carrito" class="text-sm text-neutral-500 underline hover:text-maroon">
            ← Volver al carrito
          </RouterLink>
        </div>

        <div>
          <p v-if="reservationError" class="mb-3 rounded border border-red-300 bg-red-50 p-3 text-sm text-red-700">
            {{ reservationError }}
          </p>
          <p v-if="siteStore.isClosed" class="mb-3 text-sm text-neutral-700">
            {{ siteStore.headline }} {{ siteStore.detail }}
          </p>
          <p v-else-if="!canConfirm" class="mb-3 text-xs text-neutral-500">
            Completá tu nombre, teléfono, email y los datos de entrega{{ isBranchDelivery ? ' (con la sucursal)' : '' }} para continuar.
          </p>

          <!-- En celular es una barra fija abajo con el total; en pantalla grande, un botón común. -->
          <div
            class="fixed inset-x-0 bottom-0 z-30 border-t border-neutral-200 bg-white px-6 py-3 lg:static lg:z-auto lg:border-0 lg:bg-transparent lg:p-0"
          >
            <div class="mx-auto flex max-w-5xl items-center gap-4 lg:max-w-none">
              <p class="shrink-0 text-xs text-neutral-500 lg:hidden">
                Total
                <span class="block text-base font-semibold text-neutral-900">$ {{ total.toLocaleString('es-AR') }}</span>
              </p>
              <button
                type="button"
                class="flex-1 rounded px-6 py-3 text-sm font-semibold uppercase tracking-wide text-white disabled:cursor-not-allowed disabled:bg-neutral-300"
                :class="canConfirm && !isReserving ? 'bg-maroon hover:bg-maroon-dark' : ''"
                :disabled="!canConfirm || isReserving"
                @click="confirmOrder"
              >
                {{ isReserving ? 'Reservando...' : 'Enviar comprobante por WhatsApp' }}
              </button>
            </div>
          </div>
        </div>
      </div>

      <aside class="hidden lg:sticky lg:top-6 lg:block">
        <CheckoutSummary
          :items="cartStore.items"
          :stickers="cartStore.stickerOrderLines"
          :unchosen-gift="cartStore.giftEligible && !cartStore.activeGiftSticker"
          :subtotal="cartStore.subtotal"
          :shipping-label="selectedShipping.label"
          :shipping-cost="shippingCost"
          :shipping-pending="!!selectedShipping.pending"
          :total="total"
          @remove="removeFromOrder"
          @remove-sticker="removeStickerFromOrder"
        />
      </aside>
    </div>
  </div>
</template>
