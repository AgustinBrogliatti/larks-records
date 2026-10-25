<script setup lang="ts">
import { useSiteStore } from '@/stores/site'

const siteStore = useSiteStore()
</script>

<template>
  <div
    v-if="siteStore.isClosed"
    role="status"
    class="border-b border-maroon/20 bg-maroon-tint px-6 py-3 text-center text-sm text-neutral-800"
  >
    <span class="font-semibold text-maroon">{{ siteStore.headline }}</span>
    {{ siteStore.detail }}
  </div>
</template>
