<script setup lang="ts">
import { useRoute, useRouter } from 'vue-router'
import { useRecordsStore } from '@/stores/records'

const recordsStore = useRecordsStore()
const router = useRouter()
const route = useRoute()

function onInput() {
  if (route.name !== 'catalog') {
    router.push({ name: 'catalog' })
  }
}
</script>

<template>
  <div class="relative w-full max-w-xs">
    <svg
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      stroke-width="1.8"
      class="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-neutral-400"
    >
      <circle cx="11" cy="11" r="7" />
      <path d="m20 20-3.5-3.5" stroke-linecap="round" />
    </svg>
    <input
      v-model="recordsStore.searchQuery"
      type="search"
      placeholder="Buscar por artista, álbum o género..."
      class="w-full rounded-full border border-neutral-300 bg-white py-2 pl-9 pr-4 text-sm placeholder:text-neutral-400 focus:border-neutral-500 focus:outline-none"
      @input="onInput"
    />
  </div>
</template>
