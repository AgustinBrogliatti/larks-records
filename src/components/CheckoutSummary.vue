<script setup lang="ts">
import { ref } from 'vue'
import type { VinylRecord } from '@/types/record'
import type { StickerOrderLine } from '@/stores/cart'
import { toThumbnail } from '@/services/images'

const emit = defineEmits<{
  (e: 'remove', recordId: number): void
  (e: 'remove-sticker', slug: string): void
}>()

defineProps<{
  items: { record: VinylRecord; quantity: number }[]
  stickers: StickerOrderLine[]
  // Hay sticker de regalo que le corresponde pero todavía no eligió cuál.
  unchosenGift: boolean
  subtotal: number
  shippingLabel: string
  shippingCost: number
  shippingPending: boolean
  total: number
}>()

// Si una miniatura no existe se cae a la foto original, igual que en el catálogo.
const failedThumbs = ref(new Set<number>())
function coverSrc(record: VinylRecord): string {
  return failedThumbs.value.has(record.id) ? record.images[0] : toThumbnail(record.images[0])
}
function onThumbError(record: VinylRecord) {
  failedThumbs.value = new Set(failedThumbs.value).add(record.id)
}
</script>

<template>
  <div class="rounded-lg border border-neutral-200 bg-neutral-50/70 p-5">
    <ul class="flex flex-col gap-4">
      <li v-for="item in items" :key="item.record.id" class="flex items-center gap-3 text-sm">
        <div class="relative shrink-0">
          <img
            :src="coverSrc(item.record)"
            :alt="`${item.record.artist} - ${item.record.album}`"
            class="h-14 w-14 rounded bg-neutral-200 object-cover"
            @error="onThumbError(item.record)"
          />
          <span
            class="absolute -right-2 -top-2 flex h-5 min-w-5 items-center justify-center rounded-full bg-neutral-700 px-1 text-[11px] font-semibold text-white"
          >
            {{ item.quantity }}
          </span>
        </div>
        <div class="min-w-0 flex-1">
          <p class="truncate font-medium">{{ item.record.artist }}</p>
          <p class="truncate text-neutral-600">{{ item.record.album }}</p>
        </div>
        <span class="shrink-0 font-medium">$ {{ (item.record.price * item.quantity).toLocaleString('es-AR') }}</span>
        <button
          type="button"
          class="-mr-1 shrink-0 rounded p-1 text-neutral-400 hover:text-maroon"
          :aria-label="`Quitar ${item.record.artist} - ${item.record.album} del pedido`"
          title="Quitar del pedido"
          @click="emit('remove', item.record.id)"
        >
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" class="h-4 w-4" aria-hidden="true">
            <path d="M6 6l12 12M18 6 6 18" stroke-linecap="round" />
          </svg>
        </button>
      </li>
      <li v-for="line in stickers" :key="`${line.slug}-${line.gift}`" class="flex items-center gap-3 text-sm">
        <div class="relative shrink-0">
          <img :src="line.thumb" :alt="`Sticker ${line.name}`" class="h-14 w-14 rounded bg-neutral-200 object-contain" />
          <span
            class="absolute -right-2 -top-2 flex h-5 min-w-5 items-center justify-center rounded-full bg-neutral-700 px-1 text-[11px] font-semibold text-white"
          >
            {{ line.quantity }}
          </span>
        </div>
        <div class="min-w-0 flex-1">
          <p class="truncate font-medium">Sticker{{ line.gift ? ' de regalo' : '' }}</p>
          <p class="truncate text-neutral-600">{{ line.name }}</p>
        </div>
        <span class="shrink-0 font-medium">
          {{ line.gift ? 'Gratis' : `$ ${(line.unitPrice * line.quantity).toLocaleString('es-AR')}` }}
        </span>
        <button
          v-if="!line.gift"
          type="button"
          class="-mr-1 shrink-0 rounded p-1 text-neutral-400 hover:text-maroon"
          :aria-label="`Quitar sticker ${line.name} del pedido`"
          title="Quitar del pedido"
          @click="emit('remove-sticker', line.slug)"
        >
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" class="h-4 w-4" aria-hidden="true">
            <path d="M6 6l12 12M18 6 6 18" stroke-linecap="round" />
          </svg>
        </button>
        <span v-else class="w-6 shrink-0" aria-hidden="true" />
      </li>
      <li v-if="unchosenGift" class="text-sm text-neutral-600">
        Sticker de regalo: lo elegimos nosotros.
        <RouterLink to="/carrito" class="text-maroon underline">Elegir cuál</RouterLink>
      </li>
    </ul>

    <dl class="mt-5 flex flex-col gap-1.5 border-t border-neutral-200 pt-4 text-sm text-neutral-600">
      <div class="flex justify-between">
        <dt>Subtotal</dt>
        <dd>$ {{ subtotal.toLocaleString('es-AR') }}</dd>
      </div>
      <div class="flex justify-between gap-4">
        <dt>{{ shippingLabel }}</dt>
        <dd class="shrink-0">
          {{ shippingPending ? 'Calculando…' : shippingCost === 0 ? 'Gratis' : `$ ${shippingCost.toLocaleString('es-AR')}` }}
        </dd>
      </div>
      <div class="mt-2 flex items-baseline justify-between border-t border-neutral-200 pt-3 text-base text-neutral-900">
        <dt class="font-medium">Total</dt>
        <dd class="text-xl font-semibold text-maroon">$ {{ total.toLocaleString('es-AR') }}</dd>
      </div>
    </dl>
  </div>
</template>
