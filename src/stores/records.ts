import { defineStore } from 'pinia'
import type { VinylRecord } from '@/types/record'
import { getAllRecords, getRecordById } from '@/services/recordsService'

interface RecordsState {
  records: VinylRecord[]
  loading: boolean
  error: string | null
  hasLoaded: boolean
}

export const useRecordsStore = defineStore('records', {
  state: (): RecordsState => ({
    records: [],
    loading: false,
    error: null,
    hasLoaded: false,
  }),

  getters: {
    featuredRecords: (state): VinylRecord[] => state.records.filter((r) => r.featured),
    latestRecords:
      (state) =>
      (limit = 6): VinylRecord[] =>
        [...state.records]
          .sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? ''))
          .slice(0, limit),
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
