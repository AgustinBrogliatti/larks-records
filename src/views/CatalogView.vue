<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import { useCartStore } from '@/stores/cart'
import { getFormatLabel, isReserved, isSoldOut } from '@/types/record'

const recordsStore = useRecordsStore()
const cartStore = useCartStore()

onMounted(() => {
  recordsStore.fetchRecords()
})
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <h1 class="mb-8 text-2xl font-semibold">Catálogo</h1>

    <div v-if="cartStore.notice" class="mb-6 flex items-start justify-between gap-3 rounded border border-red-300 bg-red-50 p-3 text-sm text-red-700">
      <p>{{ cartStore.notice }}</p>
      <button type="button" class="shrink-0 text-red-700 hover:text-red-900" aria-label="Cerrar aviso" @click="cartStore.setNotice(null)">
        ✕
      </button>
    </div>

    <div class="mb-10 flex flex-wrap items-end justify-between gap-x-8 gap-y-5 border-b border-neutral-200 pb-8">
      <div>
        <p class="mb-2 text-xs font-medium uppercase tracking-wide text-neutral-500">Estado</p>
        <div class="flex gap-2">
          <button
            v-for="option in ['all', 'Nuevo', 'Usado'] as const"
            :key="option"
            type="button"
            class="rounded-full border px-4 py-1.5 text-sm transition"
            :class="
              recordsStore.conditionFilter === option
                ? 'border-maroon bg-maroon text-white'
                : 'border-neutral-300 text-neutral-600 hover:border-maroon'
            "
            @click="recordsStore.conditionFilter = option"
          >
            {{ option === 'all' ? 'Todos' : option }}
          </button>
        </div>
      </div>

      <div class="ml-auto flex items-end gap-4">
        <div>
          <label for="price-sort" class="mb-2 block text-xs font-medium uppercase tracking-wide text-neutral-500">
            Ordenar por precio
          </label>
          <select
            id="price-sort"
            v-model="recordsStore.priceSort"
            class="rounded border border-neutral-300 bg-white px-3 py-1.5 text-sm focus:border-maroon focus:outline-none"
          >
            <option value="none">Relevancia</option>
            <option value="price-asc">Menor a mayor</option>
            <option value="price-desc">Mayor a menor</option>
          </select>
        </div>

        <button
          v-if="recordsStore.hasActiveFilters"
          type="button"
          class="text-sm text-neutral-500 underline hover:text-maroon"
          @click="recordsStore.resetFilters()"
        >
          Limpiar filtros
        </button>
      </div>
    </div>

    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando discos...</p>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>
    <p v-else-if="recordsStore.filteredRecords.length === 0" class="text-neutral-500">
      No encontramos discos que coincidan con los filtros seleccionados.
    </p>

    <template v-else>
      <p class="mb-6 text-sm text-neutral-500">
        {{ recordsStore.filteredRecords.length }}
        {{ recordsStore.filteredRecords.length === 1 ? 'disco encontrado' : 'discos encontrados' }}
      </p>

      <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
        <article
          v-for="record in recordsStore.filteredRecords"
          :key="record.id"
          class="catalog-card group flex flex-col rounded-lg border border-neutral-200 bg-neutral-50/70 p-3 shadow-[0_1px_2px_rgba(0,0,0,0.04)]"
          :class="isSoldOut(record) || isReserved(record) ? 'opacity-60' : ''"
        >
          <RouterLink :to="{ name: 'record-detail', params: { id: record.id } }" class="relative overflow-hidden rounded-lg">
            <img
              :src="record.images[0]"
              :alt="`${record.artist} - ${record.album}`"
              class="catalog-card-image mb-3 aspect-square w-full rounded object-cover"
              loading="lazy"
            />
            <span
              v-if="isSoldOut(record)"
              class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
            >
              Vendido
            </span>
            <span
              v-else-if="isReserved(record)"
              class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
            >
              Reservado
            </span>
          </RouterLink>
          <p class="text-sm font-medium">{{ record.artist }}</p>
          <p class="text-sm text-neutral-600">{{ record.album }}</p>
          <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
          <p class="mt-1 flex flex-wrap items-center gap-2 text-xs">
            <span v-if="record.condition === 'Nuevo'" class="rounded-full border border-maroon/20 bg-maroon/10 px-2 py-0.5 font-medium text-maroon">
              Sellado
            </span>
            <span v-else class="text-neutral-600">
              Usado
            </span>
            <span v-if="getFormatLabel(record)" class="rounded-full border border-neutral-300 bg-neutral-100 px-2 py-0.5 font-medium text-neutral-600">
              {{ getFormatLabel(record) }}
            </span>
            <span class="text-neutral-500">{{ record.genre }}</span>
          </p>
        </article>
      </div>
    </template>
  </div>
</template>
