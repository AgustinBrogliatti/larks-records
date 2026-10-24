<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  page: number
  totalPages: number
}>()

const emit = defineEmits<{
  (e: 'update:page', page: number): void
}>()

// Muestra todos los números si son pocos; si hay muchas páginas deja la primera, la última
// y las vecinas de la actual, con "…" en los saltos.
const items = computed<(number | '…')[]>(() => {
  const total = props.totalPages
  if (total <= 7) return Array.from({ length: total }, (_, i) => i + 1)
  const pages = new Set([1, total, props.page - 1, props.page, props.page + 1])
  const sorted = [...pages].filter((p) => p >= 1 && p <= total).sort((a, b) => a - b)
  const result: (number | '…')[] = []
  sorted.forEach((p, i) => {
    if (i > 0 && p - sorted[i - 1] > 1) result.push('…')
    result.push(p)
  })
  return result
})

function go(page: number) {
  if (page < 1 || page > props.totalPages || page === props.page) return
  emit('update:page', page)
}
</script>

<template>
  <nav v-if="totalPages > 1" aria-label="Paginación del catálogo" class="mt-12 flex flex-wrap items-center justify-center gap-2">
    <button
      type="button"
      class="rounded border border-neutral-300 px-3 py-1.5 text-sm text-neutral-600 transition hover:border-maroon disabled:cursor-not-allowed disabled:opacity-40 disabled:hover:border-neutral-300"
      :disabled="page === 1"
      @click="go(page - 1)"
    >
      Anterior
    </button>

    <template v-for="(item, index) in items" :key="`${item}-${index}`">
      <span v-if="item === '…'" class="px-1 text-neutral-400" aria-hidden="true">…</span>
      <button
        v-else
        type="button"
        class="h-9 min-w-9 rounded border px-2 text-sm transition"
        :class="
          item === page
            ? 'border-maroon bg-maroon text-white'
            : 'border-neutral-300 text-neutral-600 hover:border-maroon'
        "
        :aria-current="item === page ? 'page' : undefined"
        :aria-label="`Página ${item}`"
        @click="go(item)"
      >
        {{ item }}
      </button>
    </template>

    <button
      type="button"
      class="rounded border border-neutral-300 px-3 py-1.5 text-sm text-neutral-600 transition hover:border-maroon disabled:cursor-not-allowed disabled:opacity-40 disabled:hover:border-neutral-300"
      :disabled="page === totalPages"
      @click="go(page + 1)"
    >
      Siguiente
    </button>
  </nav>
</template>
