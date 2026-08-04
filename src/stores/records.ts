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
    featuredRecords: (state): VinylRecord[] => sortSoldLast(state.records.filter((r) => r.featured)),
    latestRecords:
      (state) =>
      (limit = 6): VinylRecord[] =>
        sortSoldLast(
          [...state.records].sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? '')),
        ).slice(0, limit),
    hasActiveFilters: (state): boolean => state.conditionFilter !== 'all' || state.priceSort !== 'none',
    filteredRecords: (state): VinylRecord[] => {
      const query = normalize(state.searchQuery.trim())
      const results = state.records.filter((record) => {
        if (query) {
          const matchesQuery = [record.artist, record.album, record.genre].some((field) =>
            normalize(field).includes(query),
          )
          if (!matchesQuery) return false
        }
        if (state.conditionFilter !== 'all' && record.condition !== state.conditionFilter) return false
        return true
      })
      if (state.priceSort === 'price-asc') results.sort((a, b) => a.price - b.price)
      if (state.priceSort === 'price-desc') results.sort((a, b) => b.price - a.price)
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
