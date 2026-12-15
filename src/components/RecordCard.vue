<script setup lang="ts">
import { computed, ref } from 'vue'
import type { VinylRecord } from '@/types/record'
import { toThumbnail } from '@/services/images'
import { getRecordPath } from '@/lib/slug'
import { getDisplayGenre, getFormatLabel, isLastUnit, isOnSale, isReserved, isSoldOut } from '@/types/record'

const props = defineProps<{ record: VinylRecord }>()

const soldOut = computed(() => isSoldOut(props.record))
const reserved = computed(() => isReserved(props.record))
const lastUnit = computed(() => isLastUnit(props.record))
const onSale = computed(() => isOnSale(props.record))
const formatLabel = computed(() => getFormatLabel(props.record))
const displayGenre = computed(() => getDisplayGenre(props.record))

// La grilla usa la miniatura de la portada (/records/x/thumb-1.jpg, ~100KB) en vez de la foto
// completa (~500KB). Si una miniatura no existe (disco recién cargado, o una portada con otro
// nombre de archivo), se cae a la foto original.
const thumbFailed = ref(false)
const coverSrc = computed(() => {
  const cover = props.record.images[0]
  if (thumbFailed.value) return cover
  return toThumbnail(cover)
})
</script>

<template>
  <article
    class="flex flex-col rounded-lg border border-neutral-200 bg-neutral-50/70 p-3 shadow-[0_1px_2px_rgba(0,0,0,0.04)] transition duration-300 hover:-translate-y-1 hover:scale-[1.02] hover:border-maroon/40 hover:shadow-md"
    :class="soldOut || reserved ? 'opacity-60' : ''"
  >
    <RouterLink :to="getRecordPath(record)" class="relative overflow-hidden rounded-lg">
      <img
        :src="coverSrc"
        :alt="`${record.artist} - ${record.album}`"
        class="mb-3 aspect-square w-full rounded bg-neutral-200 object-cover"
        loading="lazy"
        decoding="async"
        @error="thumbFailed = true"
      />
      <span
        v-if="soldOut"
        class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
      >
        Vendido
      </span>
      <span
        v-else-if="reserved"
        class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
      >
        Reservado
      </span>
      <span
        v-else-if="record.preOrder"
        class="absolute left-2 top-2 rounded-full bg-maroon/90 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
      >
        A pedido
      </span>
      <span
        v-else-if="record.comingSoon"
        class="absolute left-2 top-2 max-w-[calc(100%-1rem)] rounded-full bg-maroon/90 px-2 py-1 text-center text-[9px] font-semibold uppercase leading-tight text-white"
      >
        Próximo ingreso
      </span>
      <span
        v-else-if="lastUnit"
        class="absolute left-2 top-2 flex items-center gap-1.5 rounded-full bg-neutral-900/75 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
      >
        <span class="h-1.5 w-1.5 rounded-full bg-cream" />
        Última unidad
      </span>
    </RouterLink>

    <p class="mt-0.5 text-[11px] font-medium uppercase tracking-wide text-neutral-400">
      {{ displayGenre }} · {{ record.year }}
    </p>
    <p class="text-sm font-medium">{{ record.artist }}</p>
    <p class="text-sm text-neutral-600">{{ record.album }}</p>
    <p class="mt-1 flex items-baseline gap-2">
      <span v-if="onSale" class="text-xs text-neutral-400 line-through">
        $ {{ record.originalPrice!.toLocaleString('es-AR') }}
      </span>
      <span
        class="text-sm font-semibold"
        :class="onSale ? 'rounded-lg bg-maroon px-1.5 py-0.5 text-white' : 'text-maroon'"
      >
        $ {{ record.price.toLocaleString('es-AR') }}
      </span>
    </p>
    <p class="mt-1 flex flex-wrap items-center gap-2 text-xs">
      <span v-if="record.condition === 'Nuevo'" class="rounded-full border border-maroon/20 bg-maroon/10 px-2 py-0.5 font-medium text-maroon">
        Sellado
      </span>
      <span v-else class="font-medium text-neutral-600">Usado</span>
      <span v-if="formatLabel" class="rounded-full border border-neutral-300 bg-neutral-100 px-2 py-0.5 font-medium text-neutral-600">
        {{ formatLabel }}
      </span>
    </p>
  </article>
</template>
