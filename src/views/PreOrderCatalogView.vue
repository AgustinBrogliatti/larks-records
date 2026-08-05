<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import { getFormatLabel } from '@/types/record'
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

    <div class="mb-10 rounded-lg bg-cream p-6 text-sm text-neutral-800">
      <p class="mb-3 leading-relaxed">
        Este catálogo reúne una selección de discos que nos gustaría traer en próximos pedidos, podés ser el primero en reservar mediante pre-order. También podés
        consultarnos por un título en particular que no aparezca aquí.
      </p>
      <p class="mb-4 leading-relaxed">
        Antes de reservar, te confirmamos la disponibilidad y, una vez aprobada, la reserva queda firme con una seña. El
        tiempo estimado de entrega es de 15 días hábiles.
      </p>
      <button
        type="button"
        class="rounded bg-maroon px-4 py-2 text-sm font-semibold uppercase tracking-wide text-white transition hover:bg-maroon-dark"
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
      <article
        v-for="record in recordsStore.preOrderRecords"
        :key="record.id"
        class="flex flex-col rounded-lg border border-neutral-200 bg-neutral-50/70 p-3 shadow-[0_1px_2px_rgba(0,0,0,0.04)] transition duration-300 hover:-translate-y-1 hover:scale-[1.02] hover:border-maroon/40 hover:shadow-md"
      >
        <RouterLink :to="{ name: 'record-detail', params: { id: record.id } }" class="relative">
          <img
            :src="record.images[0]"
            :alt="`${record.artist} - ${record.album}`"
            class="mb-3 aspect-square w-full rounded object-cover"
            loading="lazy"
          />
          <span
            class="absolute left-2 top-2 rounded-full bg-maroon/90 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
          >
            A pedido
          </span>
        </RouterLink>
        <p class="text-sm font-medium">{{ record.artist }}</p>
        <p class="text-sm text-neutral-600">{{ record.album }}</p>
        <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
        <p class="mt-1 flex items-center gap-2 text-xs text-neutral-500">
          <span v-if="getFormatLabel(record)" class="rounded-full border border-neutral-300 px-2 py-0.5 font-medium text-neutral-600">
            {{ getFormatLabel(record) }}
          </span>
          <span>{{ record.genre }}</span>
        </p>
      </article>
    </div>
  </div>
</template>
