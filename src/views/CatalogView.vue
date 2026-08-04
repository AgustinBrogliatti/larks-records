<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'

const recordsStore = useRecordsStore()

onMounted(() => {
  recordsStore.fetchRecords()
})
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Catálogo</h1>

    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando discos...</p>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>
    <p v-else-if="recordsStore.filteredRecords.length === 0" class="text-neutral-500">
      No encontramos discos que coincidan con "{{ recordsStore.searchQuery }}".
    </p>

    <div v-else class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
      <article v-for="record in recordsStore.filteredRecords" :key="record.id" class="flex flex-col">
        <RouterLink :to="{ name: 'record-detail', params: { id: record.id } }">
          <img
            :src="record.images[0]"
            :alt="`${record.artist} - ${record.album}`"
            class="mb-3 aspect-square w-full rounded object-cover"
            loading="lazy"
          />
        </RouterLink>
        <p class="text-sm font-medium">{{ record.artist }}</p>
        <p class="text-sm text-neutral-600">{{ record.album }}</p>
        <p class="mt-1 text-sm">$ {{ record.price.toLocaleString('es-AR') }}</p>
        <p class="text-xs text-neutral-500">{{ record.condition }} · {{ record.genre }}</p>
        <RouterLink
          :to="{ name: 'record-detail', params: { id: record.id } }"
          class="mt-2 text-xs font-medium underline"
        >
          Ver más
        </RouterLink>
      </article>
    </div>
  </div>
</template>
