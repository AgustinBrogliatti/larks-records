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

    <div class="mb-10 rounded-lg bg-cream p-6 text-neutral-900">
      <p class="mb-4 text-base font-medium leading-relaxed">
        Encargá discos que te interesen de la lista. Precio referencial sujeto a tipo de cambio — entrega
        estimada, 15 días hábiles.
      </p>
      <button
        type="button"
        class="rounded border border-maroon px-4 py-2 text-sm font-semibold uppercase tracking-wide text-maroon transition hover:bg-maroon hover:text-white"
        @click="consultOtherTitles"
      >
        Consultar por otros títulos
      </button>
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
