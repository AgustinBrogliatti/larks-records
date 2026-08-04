<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useCheckoutStore } from '@/stores/checkout'
import type { ShippingMethod } from '@/stores/checkout'
import { STORE_CONFIG } from '@/config/store'

const router = useRouter()
const cartStore = useCartStore()
const checkoutStore = useCheckoutStore()

onMounted(() => {
  if (cartStore.items.length === 0) {
    router.replace('/carrito')
  }
})

const shippingMethod = ref<ShippingMethod>('branch')
const shippingCost = computed(() =>
  shippingMethod.value === 'branch' ? STORE_CONFIG.shippingToBranch : STORE_CONFIG.shippingToHome,
)
const total = computed(() => cartStore.subtotal + shippingCost.value)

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
  const shippingLabel = shippingMethod.value === 'branch' ? 'Envío a sucursal' : 'Envío a domicilio'
  return [
    'Hola! Quiero enviar el comprobante de mi compra en Larks Records.',
    '',
    'Pedido:',
    ...lines,
    '',
    `Subtotal: $ ${cartStore.subtotal.toLocaleString('es-AR')}`,
    `${shippingLabel}: $ ${shippingCost.value.toLocaleString('es-AR')}`,
    `Total: $ ${total.value.toLocaleString('es-AR')}`,
  ].join('\n')
}

function confirmOrder() {
  const waUrl = `https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${encodeURIComponent(buildWhatsAppMessage())}`
  window.open(waUrl, '_blank', 'noopener,noreferrer')

  checkoutStore.placeOrder(cartStore.items, cartStore.subtotal, shippingMethod.value, shippingCost.value)
  cartStore.clear()
  router.push('/gracias')
}
</script>

<template>
  <div class="mx-auto max-w-3xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Finalizar compra</h1>

    <div class="flex flex-col gap-10">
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
              class="flex cursor-pointer items-center justify-between rounded border px-4 py-2.5 text-sm"
              :class="shippingMethod === 'branch' ? 'border-maroon bg-maroon-tint' : 'border-neutral-300'"
            >
              <span class="flex items-center gap-2">
                <input v-model="shippingMethod" type="radio" name="shipping" value="branch" class="accent-maroon" />
                Envío a sucursal
              </span>
              <span class="font-medium">$ {{ STORE_CONFIG.shippingToBranch.toLocaleString('es-AR') }}</span>
            </label>
            <label
              class="flex cursor-pointer items-center justify-between rounded border px-4 py-2.5 text-sm"
              :class="shippingMethod === 'home' ? 'border-maroon bg-maroon-tint' : 'border-neutral-300'"
            >
              <span class="flex items-center gap-2">
                <input v-model="shippingMethod" type="radio" name="shipping" value="home" class="accent-maroon" />
                Envío a domicilio
              </span>
              <span class="font-medium">$ {{ STORE_CONFIG.shippingToHome.toLocaleString('es-AR') }}</span>
            </label>
          </div>
        </div>

        <div class="mt-4 flex justify-between text-sm text-neutral-500">
          <span>Subtotal</span>
          <span>$ {{ cartStore.subtotal.toLocaleString('es-AR') }}</span>
        </div>
        <div class="mt-1 flex justify-between text-sm text-neutral-500">
          <span>Envío</span>
          <span>$ {{ shippingCost.toLocaleString('es-AR') }}</span>
        </div>
        <div class="mt-2 flex justify-between border-t border-neutral-200 pt-2 text-base">
          <span class="font-medium">Total a pagar</span>
          <span class="text-lg font-semibold text-maroon">$ {{ total.toLocaleString('es-AR') }}</span>
        </div>
      </section>

      <section class="rounded-lg bg-cream p-6">
        <h2 class="mb-1 text-sm font-semibold uppercase tracking-wide text-neutral-500">Datos para transferir</h2>
        <p class="mb-4 text-sm text-neutral-600">
          Todavía no aceptamos pagos con tarjeta. Hacé la transferencia por el total y enviá el comprobante por
          WhatsApp — esperá nuestra confirmación para coordinar el envío.
        </p>

        <dl class="space-y-3 text-sm">
          <div class="flex items-center justify-between gap-3">
            <div>
              <dt class="text-neutral-500">Alias</dt>
              <dd class="font-mono font-medium">{{ STORE_CONFIG.bankAlias }}</dd>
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
              <dt class="text-neutral-500">CVU</dt>
              <dd class="font-mono font-medium">{{ STORE_CONFIG.cvu }}</dd>
            </div>
            <button
              type="button"
              class="shrink-0 rounded border border-maroon px-3 py-1.5 text-xs font-semibold uppercase tracking-wide text-maroon hover:bg-maroon-tint"
              @click="copy(STORE_CONFIG.cvu, 'cvu')"
            >
              {{ copiedField === 'cvu' ? 'Copiado ✓' : 'Copiar' }}
            </button>
          </div>

          <div>
            <dt class="text-neutral-500">Titular</dt>
            <dd class="font-medium">{{ STORE_CONFIG.bankAccountName }}</dd>
          </div>
        </dl>
      </section>

      <div class="flex flex-col gap-3 sm:flex-row">
        <button
          type="button"
          class="flex-1 rounded bg-maroon px-6 py-3 text-sm font-semibold uppercase tracking-wide text-white hover:bg-maroon-dark"
          @click="confirmOrder"
        >
          Enviar comprobante por WhatsApp
        </button>
        <RouterLink
          to="/carrito"
          class="flex items-center justify-center rounded border border-neutral-300 px-6 py-3 text-sm font-semibold uppercase tracking-wide text-neutral-600 hover:border-maroon hover:text-maroon"
        >
          Volver al carrito
        </RouterLink>
      </div>
    </div>
  </div>
</template>
