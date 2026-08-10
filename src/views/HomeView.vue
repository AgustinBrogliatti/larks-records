<script setup lang="ts">
import { onMounted } from 'vue'
import { useRecordsStore } from '@/stores/records'
import { getFormatLabel, isReserved, isSoldOut } from '@/types/record'

const recordsStore = useRecordsStore()

onMounted(() => {
  recordsStore.fetchRecords()
})
</script>

<template>
  <div class="mx-auto max-w-6xl px-6 py-12">
    <section class="mb-16 overflow-hidden rounded-2xl border border-neutral-200 shadow-[0_8px_30px_rgba(0,0,0,0.06)]">
      <div class="relative min-h-[480px] w-full overflow-hidden bg-neutral-800">
        <img
          src="/banner.jpg"
          alt="Larks Records"
          fetchpriority="high"
          class="absolute inset-0 h-full w-full object-cover"
        />
        <div class="absolute inset-0 bg-black/45" />
        <div class="relative flex h-full min-h-[480px] flex-col items-center justify-center px-6 py-14 text-center">
          <div class="max-w-3xl rounded-xl bg-black/35 px-6 py-8 shadow-lg backdrop-blur-[2px] sm:px-8 sm:py-10">
            <h1>
              <img src="/logo-white.png" alt="Larks Records" class="mx-auto h-auto w-full max-w-md sm:max-w-lg md:max-w-xl" />
            </h1>
            <p class="mt-5 text-lg font-medium text-white">Tienda virtual de vinilos con base en La Plata</p>
          </div>

          <div class="mt-8 flex w-full flex-col items-center justify-center gap-3 sm:flex-row sm:gap-4">
            <RouterLink
              to="/catalogo"
              class="inline-flex items-center justify-center rounded-full bg-maroon px-6 py-3 text-sm font-semibold uppercase tracking-wide text-white transition hover:bg-maroon-dark"
            >
              Vinilos Disponibles
            </RouterLink>
            <RouterLink
              to="/a-pedido"
              class="inline-flex items-center justify-center rounded-full border border-white/70 bg-white/10 px-6 py-3 text-sm font-semibold uppercase tracking-wide text-white backdrop-blur-sm transition hover:bg-white/20"
            >
              Catálogo a pedido
            </RouterLink>
          </div>
        </div>
      </div>
    </section>

    <p v-if="recordsStore.loading" class="text-neutral-500">Cargando discos...</p>
    <p v-else-if="recordsStore.error" class="text-red-600">{{ recordsStore.error }}</p>

    <template v-else>
      <section class="mb-16">
        <h2 class="mb-6 text-xl font-semibold">Discos destacados</h2>
        <div class="grid grid-cols-2 gap-6 sm:grid-cols-3 md:grid-cols-4">
          <article
            v-for="record in recordsStore.featuredRecords"
            :key="record.id"
            class="flex flex-col rounded-lg border border-neutral-200 bg-neutral-50/70 p-3 shadow-[0_1px_2px_rgba(0,0,0,0.04)] transition duration-300 hover:-translate-y-1 hover:scale-[1.02] hover:border-maroon/40 hover:shadow-md"
            :class="isSoldOut(record) || isReserved(record) ? 'opacity-60' : ''"
          >
            <RouterLink :to="{ name: 'record-detail', params: { id: record.id } }" class="relative">
              <img
                :src="record.images[0]"
                :alt="`${record.artist} - ${record.album}`"
                class="mb-3 aspect-square w-full rounded object-cover"
                loading="lazy"
              />
              <span
                v-if="isSoldOut(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Vendido
              </span>
              <span
                v-else-if="isReserved(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Reservado
              </span>
            </RouterLink>
            <p class="text-sm font-medium">{{ record.artist }}</p>
            <p class="text-sm text-neutral-600">{{ record.album }}</p>
            <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
            <p class="mt-1 flex items-center gap-2 text-xs">
              <span
                v-if="record.condition === 'Nuevo'"
                class="rounded-full border border-maroon/20 bg-maroon/10 px-2 py-0.5 font-medium text-maroon"
              >
                Sellado
              </span>
              <span v-else class="font-medium text-neutral-600">
                {{ record.condition }}
              </span>
              <span v-if="getFormatLabel(record)" class="rounded-full border border-neutral-300 px-2 py-0.5 font-medium text-neutral-600">
                {{ getFormatLabel(record) }}
              </span>
            </p>
          </article>
        </div>
      </section>

      <section>
        <h2 class="mb-6 text-xl font-semibold">Últimos ingresos</h2>
        <div class="grid grid-cols-2 gap-6 sm:grid-cols-3 md:grid-cols-4">
          <article
            v-for="record in recordsStore.latestRecords(8)"
            :key="record.id"
            class="flex flex-col rounded-lg border border-neutral-200 bg-neutral-50/70 p-3 shadow-[0_1px_2px_rgba(0,0,0,0.04)] transition duration-300 hover:-translate-y-1 hover:scale-[1.02] hover:border-maroon/40 hover:shadow-md"
            :class="isSoldOut(record) || isReserved(record) ? 'opacity-60' : ''"
          >
            <RouterLink :to="{ name: 'record-detail', params: { id: record.id } }" class="relative">
              <img
                :src="record.images[0]"
                :alt="`${record.artist} - ${record.album}`"
                class="mb-3 aspect-square w-full rounded object-cover"
                loading="lazy"
              />
              <span
                v-if="isSoldOut(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Vendido
              </span>
              <span
                v-else-if="isReserved(record)"
                class="absolute left-2 top-2 rounded-full bg-neutral-900/85 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-white"
              >
                Reservado
              </span>
            </RouterLink>
            <p class="text-sm font-medium">{{ record.artist }}</p>
            <p class="text-sm text-neutral-600">{{ record.album }}</p>
            <p class="mt-1 text-sm font-semibold text-maroon">$ {{ record.price.toLocaleString('es-AR') }}</p>
            <p class="mt-1 flex items-center gap-2 text-xs">
              <span
                v-if="record.condition === 'Nuevo'"
                class="rounded-full border border-maroon/20 bg-maroon/10 px-2 py-0.5 font-medium text-maroon"
              >
                Sellado
              </span>
              <span v-else class="font-medium text-neutral-600">
                {{ record.condition }}
              </span>
              <span v-if="getFormatLabel(record)" class="rounded-full border border-neutral-300 px-2 py-0.5 font-medium text-neutral-600">
                {{ getFormatLabel(record) }}
              </span>
            </p>
          </article>
        </div>
      </section>
    </template>
  </div>
</template>
