import { defineStore } from 'pinia'
import type { RecordCondition, VinylRecord } from '@/types/record'
import { isSoldOut } from '@/types/record'
import { getAllRecords, getRecordById } from '@/services/recordsService'

type ConditionFilter = RecordCondition | 'all'
type PriceSort = 'none' | 'price-asc' | 'price-desc'

interface RecordsState {
  records: VinylRecord[]
  loading: boolean
  error: string | null
  hasLoaded: boolean
  searchQuery: string
  conditionFilter: ConditionFilter
  priceSort: PriceSort
}

function normalize(value: string): string {
  return value
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
}

// Los vendidos siempre van al final, sin alterar el orden relativo dentro de cada grupo.
function sortSoldLast(records: VinylRecord[]): VinylRecord[] {
  return [...records].sort((a, b) => Number(isSoldOut(a)) - Number(isSoldOut(b)))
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
  }),

  getters: {
    // El catálogo a pedido es una lista aparte: nunca se mezcla con el catálogo en stock.
    catalogRecords: (state): VinylRecord[] => state.records.filter((r) => !r.preOrder),
    preOrderRecords: (state): VinylRecord[] => state.records.filter((r) => r.preOrder),
    featuredRecords(): VinylRecord[] {
      return sortSoldLast(this.catalogRecords.filter((r: VinylRecord) => r.featured))
    },
    latestRecords() {
      return (limit = 6): VinylRecord[] =>
        sortSoldLast(
          [...this.catalogRecords].sort((a: VinylRecord, b: VinylRecord) =>
            (b.createdAt ?? '').localeCompare(a.createdAt ?? ''),
          ),
        ).slice(0, limit)
    },
    hasActiveFilters: (state): boolean => state.conditionFilter !== 'all' || state.priceSort !== 'none',
    filteredRecords(): VinylRecord[] {
      const query = normalize(this.searchQuery.trim())
      const results = this.catalogRecords.filter((record: VinylRecord) => {
        if (query) {
          const matchesQuery = [record.artist, record.album, record.genre].some((field) =>
            normalize(field).includes(query),
          )
          if (!matchesQuery) return false
        }
        if (this.conditionFilter !== 'all' && record.condition !== this.conditionFilter) return false
        return true
      })
      if (this.priceSort === 'price-asc') results.sort((a: VinylRecord, b: VinylRecord) => a.price - b.price)
      if (this.priceSort === 'price-desc') results.sort((a: VinylRecord, b: VinylRecord) => b.price - a.price)
      return sortSoldLast(results)
    },
  },

  actions: {
    resetFilters() {
      this.conditionFilter = 'all'
      this.priceSort = 'none'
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
  },
})
