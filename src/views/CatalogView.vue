<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import { useCartStore } from '@/stores/cart'
import RecordCard from '@/components/RecordCard.vue'
import { isOnSale, isSoldOut } from '@/types/record'

const recordsStore = useRecordsStore()
const cartStore = useCartStore()

// Los discos en oferta con stock van arriba de todo, en su propia grilla. Si una
// oferta está vendida vuelve al final del catálogo como cualquier otro vendido.
const offerRecords = computed(() => recordsStore.filteredRecords.filter((r) => isOnSale(r) && !isSoldOut(r)))
const offerIds = computed(() => new Set(offerRecords.value.map((r) => r.id)))

// Los "próximo ingreso" van en su propia grilla debajo de las ofertas, separados
// del stock actual (disponible o vendido), para que no se confundan con lo que ya
// se puede comprar hoy.
const comingSoonRecords = computed(() =>
  recordsStore.filteredRecords.filter((r) => r.comingSoon && !offerIds.value.has(r.id)),
)
const stockRecords = computed(() =>
  recordsStore.filteredRecords.filter((r) => !r.comingSoon && !offerIds.value.has(r.id)),
)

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
            v-for="option in ['all', 'Nuevo', 'Usado', 'oferta'] as const"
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
            {{ option === 'all' ? 'Todos' : option === 'oferta' ? 'En oferta' : option }}
          </button>
        </div>
      </div>

      <div class="flex items-end gap-4">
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

      <div v-if="offerRecords.length > 0" class="mb-10">
        <h2 class="mb-4 text-sm font-semibold uppercase tracking-wide text-maroon">Ofertas</h2>
        <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
          <RecordCard v-for="record in offerRecords" :key="record.id" :record="record" />
        </div>
        <div v-if="comingSoonRecords.length > 0 || stockRecords.length > 0" class="mt-10 border-b border-neutral-200" />
      </div>

      <div v-if="comingSoonRecords.length > 0" class="mb-10">
        <h2 class="mb-4 text-sm font-semibold uppercase tracking-wide text-maroon">Próximos ingresos</h2>
        <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
          <RecordCard v-for="record in comingSoonRecords" :key="record.id" :record="record" />
        </div>
        <div class="mt-10 border-b border-neutral-200" />
      </div>

      <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 md:grid-cols-4">
        <RecordCard v-for="record in stockRecords" :key="record.id" :record="record" />
      </div>
    </template>
  </div>
</template>
