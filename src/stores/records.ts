import { defineStore } from 'pinia'
import type { RecordCondition, VinylRecord } from '@/types/record'
import { isSoldOut, isOnSale } from '@/types/record'
import { getAllRecords, getRecordById } from '@/services/recordsService'

type ConditionFilter = RecordCondition | 'all' | 'oferta'
type PriceSort = 'none' | 'price-asc' | 'price-desc'
// Disponibilidad en el catálogo: por defecto se ve todo ("all", con los vendidos al final);
// "available" deja solo lo que se puede comprar.
export type AvailabilityFilter = 'available' | 'all'
// Ocultamos temporalmente los discos "próximo ingreso" del sitio (catálogo,
// inicio y búsqueda) para guardar la exclusividad de cara a un evento.
// Cuando termine el evento, volver a poner en false.
export const HIDE_COMING_SOON = false

interface RecordsState {
  records: VinylRecord[]
  loading: boolean
  error: string | null
  hasLoaded: boolean
  searchQuery: string
  conditionFilter: ConditionFilter
  priceSort: PriceSort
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

// Aplica el filtro de Estado y el orden por precio (o "Relevancia" = más nuevo primero)
// compartidos entre el Catálogo y el Catálogo a Pedido.
function applyConditionAndSort(
  records: VinylRecord[],
  conditionFilter: ConditionFilter,
  priceSort: PriceSort,
): VinylRecord[] {
  let results =
    conditionFilter === 'all'
      ? records
      : conditionFilter === 'oferta'
        ? records.filter(isOnSale)
        : records.filter((r) => r.condition === conditionFilter)
  if (priceSort === 'price-asc') results = [...results].sort((a, b) => a.price - b.price)
  else if (priceSort === 'price-desc') results = [...results].sort((a, b) => b.price - a.price)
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
    priceSort: 'none',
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
        this.priceSort,
      )
    },
    featuredRecords(): VinylRecord[] {
      return sortSoldLast(this.catalogRecords.filter((r: VinylRecord) => r.featured))
    },
    latestRecords() {
      return (limit = 6): VinylRecord[] => sortSoldLast(sortNewestFirst(this.catalogRecords)).slice(0, limit)
    },
    hasActiveFilters: (state): boolean => state.conditionFilter !== 'all' || state.priceSort !== 'none',
    // Igual que hasActiveFilters pero incluyendo el filtro propio del catálogo (disponibilidad).
    hasActiveCatalogFilters: (state): boolean =>
      state.conditionFilter !== 'all' || state.priceSort !== 'none' || state.availability !== 'all',
    // Catálogo con búsqueda y estado aplicados, todavía sin disponibilidad
    // (sirve de base para contar cuántos discos hay en cada botón de filtro).
    searchedRecords(): VinylRecord[] {
      const query = normalize(this.searchQuery.trim())
      const results = query
        ? this.catalogRecords.filter((record: VinylRecord) =>
            [record.artist, record.album, record.genre].some((field) => normalize(field).includes(query)),
          )
        : this.catalogRecords
      return applyConditionAndSort(results, this.conditionFilter, this.priceSort)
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
      this.priceSort = 'none'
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
