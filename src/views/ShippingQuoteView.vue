<script setup lang="ts">
import { computed, ref } from 'vue'
import ShippingQuoter from '@/components/ShippingQuoter.vue'
import { getWeightGramsForDiscs } from '@/services/shipping'

// Página para cotizar el envío sin elegir un disco: se indica cuántos discos son (un doble cuenta como
// 2, igual que en el carrito) y el código postal.
const MAX_DISCS = 12
const discs = ref(1)
const weightGrams = computed(() => getWeightGramsForDiscs(discs.value))
</script>

<template>
  <div class="mx-auto max-w-2xl px-6 py-12">
    <h1 class="text-2xl font-semibold">Cotizar envío</h1>
    <p class="mt-3 leading-relaxed text-neutral-700">
      Calculá cuánto sale el envío a tu domicilio o a la sucursal de Correo Argentino más cercana, antes de armar tu
      pedido. El precio es el mismo que vas a ver en el checkout.
    </p>

    <div class="mt-8 rounded border border-neutral-200 p-4">
      <p class="text-sm font-semibold uppercase tracking-wide text-neutral-600">Cantidad de discos</p>
      <div class="mt-3 flex items-center gap-4">
        <div class="flex items-center rounded border border-neutral-300">
          <button
            type="button"
            class="px-3 py-2 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
            aria-label="Restar disco"
            :disabled="discs <= 1"
            @click="discs--"
          >
            −
          </button>
          <span class="min-w-[2ch] text-center text-sm">{{ discs }}</span>
          <button
            type="button"
            class="px-3 py-2 text-neutral-500 hover:text-neutral-900 disabled:cursor-not-allowed disabled:opacity-40"
            aria-label="Sumar disco"
            :disabled="discs >= MAX_DISCS"
            @click="discs++"
          >
            +
          </button>
        </div>
        <p class="text-sm text-neutral-500">Un doble LP cuenta como 2 discos.</p>
      </div>
    </div>

    <ShippingQuoter class="mt-4" :weight-grams="weightGrams" />

    <p class="mt-6 text-sm text-neutral-500">
      ¿Dudas con tu envío?
      <RouterLink to="/catalogo" class="text-maroon underline hover:text-maroon-dark">Seguí mirando el catálogo</RouterLink>
      o escribinos por WhatsApp.
    </p>
  </div>
</template>
