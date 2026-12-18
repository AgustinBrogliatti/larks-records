<script setup lang="ts">
import { computed, onMounted, watch } from 'vue'
import { useRoute, useRouter, type LocationQueryRaw } from 'vue-router'
import { useRecordsStore, type AvailabilityFilter, type CatalogSort } from '@/stores/records'
import { useCartStore } from '@/stores/cart'
import RecordCard from '@/components/RecordCard.vue'
import PaginationNav from '@/components/PaginationNav.vue'

// 24 = 6 filas de 4 en pantalla grande (y también cierra justo en 2 y 3 columnas).
const PAGE_SIZE = 24

const recordsStore = useRecordsStore()
const cartStore = useCartStore()
const route = useRoute()
const router = useRouter()

type ConditionOption = 'all' | 'Nuevo' | 'Usado' | 'oferta'
type SortOption = CatalogSort

interface CatalogFilters {
  condition: ConditionOption
  sort: SortOption
  availability: AvailabilityFilter
}

// Los filtros y la página viven en la URL (/catalogo?disp=disponibles&pagina=2):
// así el botón "atrás" vuelve al mismo lugar y se puede compartir un link filtrado.
function buildQuery(filters: CatalogFilters, page: number): LocationQueryRaw {
  const query: LocationQueryRaw = {}
  if (filters.condition !== 'all') query.estado = filters.condition
  if (filters.sort === 'artist-asc') query.orden = 'artista'
  if (filters.sort === 'price-asc') query.orden = 'precio-asc'
  if (filters.sort === 'price-desc') query.orden = 'precio-desc'
  if (filters.availability === 'available') query.disp = 'disponibles'
  if (page > 1) query.pagina = String(page)
  return query
}

function queryValue(value: unknown): string {
  return Array.isArray(value) ? String(value[0] ?? '') : String(value ?? '')
}

// La URL manda: cada vez que cambia, pasa a los filtros del store.
function applyQuery(query: Record<string, unknown>) {
  const estado = queryValue(query.estado)
  recordsStore.conditionFilter = estado === 'Nuevo' || estado === 'Usado' || estado === 'oferta' ? estado : 'all'
  const orden = queryValue(query.orden)
  recordsStore.sort =
    orden === 'artista'
      ? 'artist-asc'
      : orden === 'precio-asc'
        ? 'price-asc'
        : orden === 'precio-desc'
          ? 'price-desc'
          : 'none'
  const disp = queryValue(query.disp)
  // Cualquier otro valor (por ejemplo links viejos con ?disp=vendidos o ?disp=todos) muestra todo.
  recordsStore.availability = disp === 'disponibles' ? 'available' : 'all'
}

watch(() => route.query, applyQuery, { immediate: true })

function currentFilters(): CatalogFilters {
  return {
    condition: recordsStore.conditionFilter as ConditionOption,
    sort: recordsStore.sort,
    availability: recordsStore.availability,
  }
}

// Cambiar cualquier filtro vuelve a la página 1.
function updateFilters(patch: Partial<CatalogFilters>) {
  router.replace({ path: route.path, query: buildQuery({ ...currentFilters(), ...patch }, 1) })
}

function clearFilters() {
  router.replace({ path: route.path, query: {} })
}

const conditionOptions = ['all', 'Nuevo', 'Usado', 'oferta'] as const
const availabilityOptions = computed(() => [
  { value: 'all' as const, label: 'Todos', count: recordsStore.availabilityCounts.all },
  { value: 'available' as const, label: 'Disponibles', count: recordsStore.availabilityCounts.available },
])
// Los discos en oferta no tienen sección propia: ocupan su lugar normal en el listado
// (por fecha de ingreso, o por el orden elegido) y se distinguen por la etiqueta de oferta.
// Los "próximo ingreso" van en su propia grilla arriba, separados del stock actual
// (disponible o vendido), para que no se confundan con lo que ya se puede comprar hoy.
const comingSoonRecords = computed(() => recordsStore.filteredRecords.filter((r) => r.comingSoon))

// Los destacados se fijan arriba solo en la vista "limpia" del catálogo (sin búsqueda ni filtros):
// ahí salen de la grilla principal para no repetirse. Con cualquier filtro o búsqueda se ocultan
// y la grilla muestra todo lo que coincide.
const pinnedRecords = computed(() => {
  const searching = recordsStore.searchQuery.trim() !== ''
  return searching || recordsStore.hasActiveCatalogFilters ? [] : recordsStore.pinnedFeaturedRecords
})
const pinnedIds = computed(() => new Set(pinnedRecords.value.map((r) => r.id)))
const stockRecords = computed(() =>
  recordsStore.filteredRecords.filter((r) => !r.comingSoon && !pinnedIds.value.has(r.id)),
)

// Solo el listado principal se pagina; los próximos ingresos se ven en la página 1.
const totalPages = computed(() => Math.max(1, Math.ceil(stockRecords.value.length / PAGE_SIZE)))
const currentPage = computed(() => {
  const requested = Number.parseInt(queryValue(route.query.pagina), 10)
  const page = Number.isFinite(requested) && requested > 0 ? requested : 1
  return Math.min(page, totalPages.value)
})
const pagedStockRecords = computed(() =>
  stockRecords.value.slice((currentPage.value - 1) * PAGE_SIZE, currentPage.value * PAGE_SIZE),
)

function goToPage(page: number) {
  router.push({ path: route.path, query: buildQuery(currentFilters(), page) })
}

// Si se escribe una búsqueda estando en una página avanzada, volvemos a la primera.
watch(
  () => recordsStore.searchQuery,
  () => {
    if (route.query.pagina) router.replace({ path: route.path, query: buildQuery(currentFilters(), 1) })
  },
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

    <div class="mb-10 border-b border-neutral-200 pb-8">
      <div class="flex flex-wrap items-end justify-between gap-x-8 gap-y-5">
        <div class="flex flex-wrap gap-x-8 gap-y-5">
          <div>
            <p class="mb-2 text-xs font-medium uppercase tracking-wide text-neutral-500">Estado</p>
            <div class="flex flex-wrap gap-2">
              <button
                v-for="option in conditionOptions"
                :key="option"
                type="button"
                class="rounded-full border px-4 py-1.5 text-sm transition"
                :class="
                  recordsStore.conditionFilter === option
                    ? 'border-maroon bg-maroon text-white'
                    : 'border-neutral-300 text-neutral-600 hover:border-maroon'
                "
                @click="updateFilters({ condition: option })"
              >
                {{ option === 'all' ? 'Todos' : option === 'oferta' ? 'En oferta' : option }}
              </button>
            </div>
          </div>

          <div>
            <p class="mb-2 text-xs font-medium uppercase tracking-wide text-neutral-500">Disponibilidad</p>
            <div class="flex flex-wrap gap-2">
              <button
                v-for="option in availabilityOptions"
                :key="option.value"
                type="button"
                class="rounded-full border px-4 py-1.5 text-sm transition"
                :class="
                  recordsStore.availability === option.value
                    ? 'border-maroon bg-maroon text-white'
                    : 'border-neutral-300 text-neutral-600 hover:border-maroon'
                "
                @click="updateFilters({ availability: option.value })"
              >
                {{ option.label }} ({{ option.count }})
              </button>
            </div>
          </div>
        </div>

        <div class="flex items-end gap-4">
          <div>
            <label for="catalog-sort" class="mb-2 block text-xs font-medium uppercase tracking-wide text-neutral-500">
              Ordenar por
            </label>
            <select
              id="catalog-sort"
              :value="recordsStore.sort"
              class="rounded border border-neutral-300 bg-white px-3 py-1.5 text-sm focus:border-maroon focus:outline-none"
              @change="updateFilters({ sort: ($event.target as HTMLSelectElement).value as SortOption })"
            >
              <option value="none">Relevancia</option>
              <option value="artist-asc">Artista (A-Z)</option>
              <option value="price-asc">Precio: menor a mayor</option>
              <option value="price-desc">Precio: mayor a menor</option>
            </select>
          </div>

          <button
            v-if="recordsStore.hasActiveCatalogFilters"
            type="button"
            class="text-sm text-neutral-500 underline hover:text-maroon"
            @click="clearFilters()"
          >
            Limpiar filtros
          </button>
        </div>
      </div>

    </div>

    <div
      v-if="recordsStore.loading"
      class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 lg:grid-cols-4"
      aria-busy="true"
      aria-label="Cargando discos"
    >
      <div v-for="n in 10" :key="n" class="animate-pulse rounded-lg border border-neutral-200 bg-neutral-50/70 p-3">
        <div class="mb-3 aspect-square w-full rounded bg-neutral-200" />
        <div class="mb-2 h-3 w-1/3 rounded bg-neutral-200" />
        <div class="mb-2 h-4 w-3/4 rounded bg-neutral-200" />
        <div class="h-3 w-1/2 rounded bg-neutral-200" />
      </div>
    </div>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>
    <p v-else-if="recordsStore.filteredRecords.length === 0" class="text-neutral-500">
      No encontramos discos que coincidan con los filtros seleccionados.
    </p>

    <template v-else>
      <p class="mb-6 text-sm text-neutral-500">
        {{ recordsStore.filteredRecords.length }}
        {{ recordsStore.filteredRecords.length === 1 ? 'disco encontrado' : 'discos encontrados' }}
      </p>

      <div v-if="currentPage === 1 && pinnedRecords.length > 0" class="mb-10">
        <h2 class="mb-4 text-sm font-semibold uppercase tracking-wide text-maroon">Discos destacados</h2>
        <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 lg:grid-cols-4">
          <RecordCard v-for="record in pinnedRecords" :key="record.id" :record="record" />
        </div>
        <div class="mt-10 border-b border-neutral-200" />
      </div>

      <div v-if="currentPage === 1 && comingSoonRecords.length > 0" class="mb-10">
        <h2 class="mb-4 text-sm font-semibold uppercase tracking-wide text-maroon">Próximos ingresos</h2>
        <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 lg:grid-cols-4">
          <RecordCard v-for="record in comingSoonRecords" :key="record.id" :record="record" />
        </div>
        <div class="mt-10 border-b border-neutral-200" />
      </div>

      <div class="grid grid-cols-2 gap-x-6 gap-y-10 sm:grid-cols-3 lg:grid-cols-4">
        <RecordCard v-for="record in pagedStockRecords" :key="record.id" :record="record" />
      </div>

      <PaginationNav :page="currentPage" :total-pages="totalPages" @update:page="goToPage" />
    </template>
  </div>
</template>
