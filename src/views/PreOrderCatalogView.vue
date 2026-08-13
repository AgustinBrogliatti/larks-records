<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import RecordCard from '@/components/RecordCard.vue'
import { STORE_CONFIG } from '@/config/store'

const recordsStore = useRecordsStore()

onMounted(() => {
  recordsStore.fetchRecords()
})

function consultOtherTitles() {
  const message = encodeURIComponent('Hola! Quiero consultar por otros títulos para traer a pedido.')
  window.open(`https://wa.me/${STORE_CONFIG.whatsappNumber}?text=${message}`, '_blank', 'noopener,noreferrer')
}
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <h1 class="mb-4 text-2xl font-semibold">Catálogo a Pedido</h1>

    <div class="relative mb-10 overflow-hidden rounded-lg bg-maroon px-6 py-8 text-white sm:px-10">
      <img
        src="/favicon.png"
        alt=""
        aria-hidden="true"
        class="pointer-events-none absolute -right-10 -top-12 h-48 w-48 opacity-15 sm:h-64 sm:w-64"
      />
      <div class="relative flex flex-col items-start gap-5 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <p class="text-xs font-semibold uppercase tracking-[0.2em] text-cream">Buscás algo puntual?</p>
          <h2 class="mt-1 max-w-md text-xl font-semibold leading-snug sm:text-2xl">
            ¿No está en el catálogo? Te lo conseguimos.
          </h2>
        </div>
        <button
          type="button"
          class="shrink-0 rounded-full bg-cream px-6 py-3 text-sm font-semibold uppercase tracking-wide text-neutral-900 transition hover:bg-white"
          @click="consultOtherTitles"
        >
          Consultá por tu disco a pedido!
        </button>
      </div>
    </div>

    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando discos...</p>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>
    <p v-else-if="recordsStore.preOrderRecords.length === 0" class="text-neutral-500">
      Por ahora no tenemos discos a pedido publicados.
    </p>

    <div v-else class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
      <RecordCard v-for="record in recordsStore.preOrderRecords" :key="record.id" :record="record" />
    </div>
  </div>
</template>
