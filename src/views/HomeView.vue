<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import { isSoldOut } from '@/types/record'

const recordsStore = useRecordsStore()

onMounted(() => {
  recordsStore.fetchRecords()
})
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <section class="mb-16 rounded-lg bg-cream px-6 py-14 text-center">
      <img src="/logo.png" alt="Larks Records" class="mx-auto h-24 w-auto" />
      <p class="mt-4 text-neutral-600">Discos de vinilo, cuidadosamente seleccionados.</p>
    </section>

    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando discos...</p>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>

    <template v-else>
      <section class="mb-16">
        <h2 class="mb-6 text-xl font-semibold">Discos destacados</h2>
        <div class="grid grid-cols-2 gap-6 sm:grid-cols-3 md:grid-cols-4">
          <RouterLink
            v-for="record in recordsStore.featuredRecords"
            :key="record.id"
            :to="{ name: 'record-detail', params: { id: record.id } }"
            class="group block"
            :class="isSoldOut(record) ? 'opacity-60' : ''"
          >
            <div class="relative">
              <img
                :src="record.images[0]"
                :alt="`${record.artist} - ${record.album}`"
                class="mb-3 aspect-square w-full rounded object-cover"
                loading="lazy"
              />
              <span
                v-if="isSoldOut(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Vendido
              </span>
            </div>
            <p class="text-sm font-medium">{{ record.artist }}</p>
            <p class="text-sm text-neutral-600">{{ record.album }}</p>
            <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
          </RouterLink>
        </div>
      </section>

      <section>
        <h2 class="mb-6 text-xl font-semibold">Últimos ingresos</h2>
        <div class="grid grid-cols-2 gap-6 sm:grid-cols-3 md:grid-cols-4">
          <RouterLink
            v-for="record in recordsStore.latestRecords(8)"
            :key="record.id"
            :to="{ name: 'record-detail', params: { id: record.id } }"
            class="group block"
            :class="isSoldOut(record) ? 'opacity-60' : ''"
          >
            <div class="relative">
              <img
                :src="record.images[0]"
                :alt="`${record.artist} - ${record.album}`"
                class="mb-3 aspect-square w-full rounded object-cover"
                loading="lazy"
              />
              <span
                v-if="isSoldOut(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Vendido
              </span>
            </div>
            <p class="text-sm font-medium">{{ record.artist }}</p>
            <p class="text-sm text-neutral-600">{{ record.album }}</p>
            <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
          </RouterLink>
        </div>
      </section>
    </template>
  </div>
</template>
