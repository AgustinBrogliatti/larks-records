import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'
import { getAllRecords, getRecordById } from '@/services/recordsService'

interface RecordsState {
  records: VinylRecord[]
  loading: boolean
  error: string | null
  hasLoaded: boolean
  searchQuery: string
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
  }),

  getters: {
    featuredRecords: (state): VinylRecord[] => state.records.filter((r) => r.featured),
    latestRecords:
      (state) =>
      (limit = 6): VinylRecord[] =>
        [...state.records]
          .sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? ''))
          .slice(0, limit),
    filteredRecords: (state): VinylRecord[] => {
      const query = normalize(state.searchQuery.trim())
      if (!query) return state.records
      return state.records.filter((record) =>
        [record.artist, record.album, record.genre].some((field) => normalize(field).includes(query)),
      )
    },
  },

  actions: {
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
