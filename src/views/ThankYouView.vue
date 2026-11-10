<script setup lang="ts">
import { useCheckoutStore } from '@/stores/checkout'
import { STORE_CONFIG } from '@/config/store'

const checkoutStore = useCheckoutStore()
</script>

<template>
  <div class="mx-auto max-w-2xl px-6 py-16 text-center">
    <div v-if="checkoutStore.lastOrder">
      <h1 class="text-3xl font-semibold">
        ¡Gracias{{ checkoutStore.lastOrder.customer.name ? `, ${checkoutStore.lastOrder.customer.name}` : '' }}!
      </h1>
      <p class="mt-3 text-neutral-900 leading-relaxed">
        Ya te abrimos WhatsApp para que nos envíes el comprobante. Apenas lo confirmemos, coordinamos
        {{ checkoutStore.lastOrder.shippingMethod.startsWith('pickup') ? 'el retiro' : 'el envío' }}.
      </p>

      <ul class="mt-8 divide-y divide-neutral-200 border-y border-neutral-200 text-left">
        <li
          v-for="item in checkoutStore.lastOrder.items"
          :key="item.record.id"
          class="flex items-center justify-between gap-4 py-3 text-sm"
        >
          <span>{{ item.quantity }}x {{ item.record.artist }} — {{ item.record.album }}</span>
          <span class="font-medium">$ {{ (item.record.price * item.quantity).toLocaleString('es-AR') }}</span>
        </li>
        <li
          v-for="line in checkoutStore.lastOrder.stickers"
          :key="`${line.slug}-${line.gift}`"
          class="flex items-center justify-between gap-4 py-3 text-sm"
        >
          <span>{{ line.quantity }}x Sticker {{ line.name }}{{ line.gift ? ' (regalo)' : '' }}</span>
          <span class="font-medium">{{ line.gift ? 'Gratis' : `$ ${(line.unitPrice * line.quantity).toLocaleString('es-AR')}` }}</span>
        </li>
      </ul>
      <div class="mt-3 flex justify-between text-sm text-neutral-500">
        <span>Subtotal</span>
        <span>$ {{ checkoutStore.lastOrder.subtotal.toLocaleString('es-AR') }}</span>
      </div>
      <div class="mt-1 flex justify-between text-sm text-neutral-500">
        <span>{{ checkoutStore.lastOrder.shippingLabel }}</span>
        <span>{{ checkoutStore.lastOrder.shippingCost === 0 ? 'Gratis' : `$ ${checkoutStore.lastOrder.shippingCost.toLocaleString('es-AR')}` }}</span>
      </div>
      <div class="mt-2 flex justify-between border-t border-neutral-200 pt-2 text-base">
        <span class="font-medium">Total</span>
        <span class="text-lg font-semibold text-maroon">$ {{ checkoutStore.lastOrder.total.toLocaleString('es-AR') }}</span>
      </div>

      <div class="mt-8 rounded-lg border border-maroon/20 bg-maroon-tint p-6 text-left text-sm text-neutral-800">
        <p class="font-medium text-neutral-900">Esperá nuestra confirmación</p>
        <p class="mt-1 leading-relaxed">
          Si todavía no enviaste el comprobante, podés hacerlo por WhatsApp al
          <a :href="`https://wa.me/${STORE_CONFIG.whatsappNumber}`" target="_blank" rel="noopener noreferrer" class="text-maroon underline">
            {{ STORE_CONFIG.whatsappDisplay }}
          </a>
          con estos datos:
        </p>

        <dl class="mt-4 space-y-2">
          <div class="flex justify-between gap-3">
            <dt class="text-neutral-500">Alias</dt>
            <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.bankAlias }}</dd>
          </div>
          <div class="flex justify-between gap-3">
            <dt class="text-neutral-500">CBU</dt>
            <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.CBU }}</dd>
          </div>
          <div class="flex justify-between gap-3">
            <dt class="text-neutral-500">Banco</dt>
            <dd class="font-medium text-neutral-800">{{ STORE_CONFIG.bankName }}</dd>
          </div>
          <div class="flex justify-between gap-3">
            <dt class="text-neutral-500">Titular</dt>
            <dd class="font-medium text-neutral-800">{{ STORE_CONFIG.bankAccountName }}</dd>
          </div>
          <div class="flex justify-between gap-3">
            <dt class="text-neutral-500">CUIL</dt>
            <dd class="font-mono font-medium text-neutral-800">{{ STORE_CONFIG.cuil }}</dd>
          </div>
        </dl>

        <p class="mt-4 leading-relaxed">
          Recordá que el producto queda reservado solo por 24hs hasta que envíes el comprobante de pago — pasado
          ese tiempo, vuelve a estar disponible en la tienda.
        </p>
      </div>
    </div>

    <div v-else>
      <h1 class="text-2xl font-semibold">No encontramos un pedido reciente</h1>
      <p class="mt-3 text-neutral-600">Si acabás de comprar algo, revisá WhatsApp para confirmar el envío del comprobante.</p>
    </div>

    <RouterLink to="/catalogo" class="mt-10 inline-block text-sm text-maroon underline">
      ← Seguir comprando
    </RouterLink>
  </div>
</template>
