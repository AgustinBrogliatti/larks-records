<script setup lang="ts">
import { onMounted, ref, watch } from 'vue'
import { useRecordsStore } from '@/stores/records'
import type { VinylRecord } from '@/types/record'

const props = defineProps<{ id: number }>()

const recordsStore = useRecordsStore()
const record = ref<VinylRecord | null>(null)
const notFound = ref(false)
const activeImage = ref(0)
const quantity = ref(1)

async function loadRecord() {
  notFound.value = false
  activeImage.value = 0
  quantity.value = 1
  if (!recordsStore.hasLoaded) {
    await recordsStore.fetchRecords()
  }
  const found = await recordsStore.getRecord(props.id)
  record.value = found ?? null
  notFound.value = !found
}

onMounted(loadRecord)
watch(() => props.id, loadRecord)
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando...</p>
    <p v-else-if="notFound" class="text-neutral-600">
      No encontramos este disco.
      <RouterLink to="/catalogo" class="underline">Volver al catálogo</RouterLink>
    </p>

    <div v-else-if="record" class="grid gap-10 md:grid-cols-2">
      <div>
        <img
          :src="record.images[activeImage]"
          :alt="`${record.artist} - ${record.album}`"
          class="aspect-square w-full rounded object-cover"
        />
        <div v-if="record.images.length > 1" class="mt-3 flex gap-3">
          <button
            v-for="(image, index) in record.images"
            :key="image"
            type="button"
            class="h-16 w-16 overflow-hidden rounded border"
            :class="index === activeImage ? 'border-neutral-900' : 'border-neutral-200'"
            @click="activeImage = index"
          >
            <img :src="image" :alt="`${record.artist} - ${record.album} ${index + 1}`" class="h-full w-full object-cover" />
          </button>
        </div>
      </div>

      <div>
        <p class="text-sm uppercase tracking-wide text-neutral-500">{{ record.artist }}</p>
        <h1 class="mt-1 text-2xl font-semibold">{{ record.album }}</h1>
        <p class="mt-4 text-xl">$ {{ record.price.toLocaleString('es-AR') }}</p>


        <dl class="mt-6 grid grid-cols-2 gap-4 text-sm">
          <div>
            <dt class="text-neutral-500">Estado</dt>
            <dd>{{ record.condition }}</dd>
          </div>
          <div>
            <dt class="text-neutral-500">Año</dt>
            <dd>{{ record.year }}</dd>
          </div>
          <div>
            <dt class="text-neutral-500">Género</dt>
            <dd>{{ record.genre }}</dd>
          </div>
        </dl>

                <div class="mt-6 flex items-stretch gap-3">
          <div class="flex items-center rounded border border-neutral-300">
            <button
              type="button"
              class="px-3 py-2 text-neutral-500 hover:text-neutral-900"
              aria-label="Restar cantidad"
              @click="quantity = Math.max(1, quantity - 1)"
            >
              −
            </button>
            <span class="min-w-[2ch] text-center text-sm">{{ quantity }}</span>
            <button
              type="button"
              class="px-3 py-2 text-neutral-500 hover:text-neutral-900"
              aria-label="Sumar cantidad"
              @click="quantity += 1"
            >
              +
            </button>
          </div>
          <button
            type="button"
            class="flex-1 rounded bg-neutral-900 px-6 py-2 text-sm font-semibold uppercase tracking-wide text-white hover:bg-neutral-800"
          >
            Agregar al carrito
          </button>
        </div>
        
        <p class="mt-6 leading-relaxed text-neutral-700">{{ record.description }}</p>

        <RouterLink to="/catalogo" class="mt-8 inline-block text-sm underline">
          ← Volver al catálogo
        </RouterLink>
      </div>
    </div>
  </div>
</template>
