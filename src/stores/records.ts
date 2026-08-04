import { defineStore } from 'pinia'
import type { RecordCondition, VinylRecord } from '@/types/record'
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
  genreFilter: string
  priceSort: PriceSort
}

function normalize(value: string): string {
  return value
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
}

export const useRecordsStore = defineStore('records', {
  state: (): RecordsState => ({
    records: [],
    loading: false,
    error: null,
    hasLoaded: false,
    searchQuery: '',
    conditionFilter: 'all',
    genreFilter: 'all',
    priceSort: 'none',
  }),

  getters: {
    featuredRecords: (state): VinylRecord[] => state.records.filter((r) => r.featured),
    latestRecords:
      (state) =>
      (limit = 6): VinylRecord[] =>
        [...state.records]
          .sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? ''))
          .slice(0, limit),
    genres: (state): string[] =>
      Array.from(new Set(state.records.map((r) => r.genre))).sort((a, b) => a.localeCompare(b, 'es')),
    hasActiveFilters: (state): boolean =>
      state.conditionFilter !== 'all' || state.genreFilter !== 'all' || state.priceSort !== 'none',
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
        if (state.genreFilter !== 'all' && record.genre !== state.genreFilter) return false
        return true
      })
      if (state.priceSort === 'price-asc') return results.sort((a, b) => a.price - b.price)
      if (state.priceSort === 'price-desc') return results.sort((a, b) => b.price - a.price)
      return results
    },
  },

  actions: {
    resetFilters() {
      this.conditionFilter = 'all'
      this.genreFilter = 'all'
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
