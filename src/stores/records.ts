import { defineStore } from 'pinia'
import type { RecordCondition, VinylRecord } from '@/types/record'
import { isSoldOut, isOnSale } from '@/types/record'
import { getAllRecords, getRecordById } from '@/services/recordsService'
import { getRecordSlug } from '@/lib/slug'

type ConditionFilter = RecordCondition | 'all' | 'oferta'
// "none" = relevancia (lo más nuevo primero); "artist-asc" agrupa los discos de cada artista.
export type CatalogSort = 'none' | 'artist-asc' | 'price-asc' | 'price-desc'
// Disponibilidad en el catálogo: por defecto se ve todo ("all", con los vendidos al final);
// "available" deja solo lo que se puede comprar.
export type AvailabilityFilter = 'available' | 'all'
// Ocultamos temporalmente los discos "próximo ingreso" del sitio (catálogo,
// inicio y búsqueda) para guardar la exclusividad de cara a un evento.
// Cuando termine el evento, volver a poner en false.
export const HIDE_COMING_SOON = false
// Cantidad de discos destacados que se fijan arriba del catálogo.
const PINNED_FEATURED_COUNT = 4

interface RecordsState {
  records: VinylRecord[]
  loading: boolean
  error: string | null
  hasLoaded: boolean
  searchQuery: string
  conditionFilter: ConditionFilter
  sort: CatalogSort
  availability: AvailabilityFilter
}

function normalize(value: string): string {
  return value
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
}

function matchesAvailability(record: VinylRecord, availability: AvailabilityFilter): boolean {
  if (availability === 'all') return true
  return !isSoldOut(record)
}

// Los vendidos siempre van al final, sin alterar el orden relativo dentro de cada grupo.
function sortSoldLast(records: VinylRecord[]): VinylRecord[] {
  return [...records].sort((a, b) => Number(isSoldOut(a)) - Number(isSoldOut(b)))
}

// Por defecto, lo cargado más recientemente aparece primero.
function sortNewestFirst(records: VinylRecord[]): VinylRecord[] {
  return [...records].sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? ''))
}

// Clave para ordenar por artista: sin tildes ni mayúsculas, y sin el "The" inicial
// (así "The Chemical Brothers" queda en la C, junto a los demás discos del artista).
function artistSortKey(artist: string): string {
  return normalize(artist.trim()).replace(/^the\s+/, '')
}

// Por artista (A-Z); dentro de cada artista, primero lo disponible y después por título.
function sortByArtist(records: VinylRecord[]): VinylRecord[] {
  return [...records].sort(
    (a, b) =>
      artistSortKey(a.artist).localeCompare(artistSortKey(b.artist)) ||
      Number(isSoldOut(a)) - Number(isSoldOut(b)) ||
      normalize(a.album).localeCompare(normalize(b.album)),
  )
}

// Aplica el filtro de Estado y el orden elegido (o "Relevancia" = más nuevo primero)
// compartidos entre el Catálogo y el Catálogo a Pedido.
function applyConditionAndSort(
  records: VinylRecord[],
  conditionFilter: ConditionFilter,
  sort: CatalogSort,
): VinylRecord[] {
  let results =
    conditionFilter === 'all'
      ? records
      : conditionFilter === 'oferta'
        ? records.filter(isOnSale)
        : records.filter((r) => r.condition === conditionFilter)
  // Por artista no se mandan los vendidos al final del listado: cortarían los discos de cada artista.
  if (sort === 'artist-asc') return sortByArtist(results)
  if (sort === 'price-asc') results = [...results].sort((a, b) => a.price - b.price)
  else if (sort === 'price-desc') results = [...results].sort((a, b) => b.price - a.price)
  else results = sortNewestFirst(results)
  return sortSoldLast(results)
}

export const useRecordsStore = defineStore('records', {
  state: (): RecordsState => ({
    records: [],
    loading: false,
    error: null,
    hasLoaded: false,
    searchQuery: '',
    conditionFilter: 'all',
    sort: 'none',
    availability: 'all',
  }),

  getters: {
    // El catálogo a pedido es una lista aparte: nunca se mezcla con el catálogo en stock.
    catalogRecords: (state): VinylRecord[] =>
      state.records.filter((r) => !r.preOrder && !(HIDE_COMING_SOON && r.comingSoon)),
    preOrderRecords(): VinylRecord[] {
      return applyConditionAndSort(
        this.records.filter((r: VinylRecord) => r.preOrder),
        this.conditionFilter,
        this.sort,
      )
    },
    featuredRecords(): VinylRecord[] {
      return sortSoldLast(this.catalogRecords.filter((r: VinylRecord) => r.featured))
    },
    // Los que van fijados arriba del catálogo: los marcados como destacados (columna `featured`),
    // como máximo 4 y con los vendidos al final, así que un disco agotado cede su lugar a otro.
    pinnedFeaturedRecords(): VinylRecord[] {
      return sortSoldLast(this.catalogRecords.filter((r: VinylRecord) => r.featured && !r.comingSoon)).slice(
        0,
        PINNED_FEATURED_COUNT,
      )
    },
    latestRecords() {
      return (limit = 6): VinylRecord[] => sortSoldLast(sortNewestFirst(this.catalogRecords)).slice(0, limit)
    },
    hasActiveFilters: (state): boolean => state.conditionFilter !== 'all' || state.sort !== 'none',
    // Igual que hasActiveFilters pero incluyendo el filtro propio del catálogo (disponibilidad).
    hasActiveCatalogFilters: (state): boolean =>
      state.conditionFilter !== 'all' || state.sort !== 'none' || state.availability !== 'all',
    // Catálogo con búsqueda y estado aplicados, todavía sin disponibilidad
    // (sirve de base para contar cuántos discos hay en cada botón de filtro).
    searchedRecords(): VinylRecord[] {
      const query = normalize(this.searchQuery.trim())
      const results = query
        ? this.catalogRecords.filter((record: VinylRecord) =>
            [record.artist, record.album, record.genre].some((field) => normalize(field).includes(query)),
          )
        : this.catalogRecords
      return applyConditionAndSort(results, this.conditionFilter, this.sort)
    },
    filteredRecords(): VinylRecord[] {
      return this.searchedRecords.filter((r: VinylRecord) => matchesAvailability(r, this.availability))
    },
    // Cantidades de cada botón de disponibilidad, con búsqueda y estado aplicados.
    availabilityCounts(): Record<AvailabilityFilter, number> {
      const base: VinylRecord[] = this.searchedRecords
      return {
        available: base.filter((r) => matchesAvailability(r, 'available')).length,
        all: base.length,
      }
    },
  },

  actions: {
    resetFilters() {
      this.conditionFilter = 'all'
      this.sort = 'none'
    },
    resetCatalogFilters() {
      this.resetFilters()
      this.availability = 'all'
    },
    async fetchRecords() {
      if (this.hasLoaded) return
      this.loading = true
      this.error = null
      try {
        this.records = await getAllRecords()
        this.hasLoaded = true
      } catch (err) {
        this.error = err instanceof Error ? err.message : 'No se pudieron cargar los discos.'
      } finally {
        this.loading = false
      }
    },

    // Busca por el slug de la URL (/discos/boards-of-canada-hi-scores). Si llega un id numérico
    // (links viejos como /discos/412) lo resuelve igual, y la vista redirige al slug.
    async getRecordBySlug(slug: string): Promise<VinylRecord | undefined> {
      const bySlug = this.records.find((r) => getRecordSlug(r) === slug)
      if (bySlug) return bySlug
      return /^\d+$/.test(slug) ? this.getRecord(Number(slug)) : undefined
    },

    async getRecord(id: number): Promise<VinylRecord | undefined> {
      const cached = this.records.find((r) => r.id === id)
      if (cached) return cached
      return getRecordById(id)
    },

    // El listado del catálogo viene sin descripción ni datos de edición: acá se piden
    // completos y se guardan en el store, así no se vuelven a pedir.
    async loadRecordDetail(id: number): Promise<VinylRecord | undefined> {
      const cached = this.records.find((r) => r.id === id)
      if (cached?.detailLoaded) return cached
      const full = await getRecordById(id)
      if (full) {
        const index = this.records.findIndex((r) => r.id === id)
        if (index >= 0) this.records[index] = full
      }
      return full
    },
  },
})
