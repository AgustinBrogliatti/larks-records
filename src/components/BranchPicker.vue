<script setup lang="ts">
import { computed, onBeforeUnmount, ref, watch } from 'vue'
import { searchBranches, type CorreoBranch } from '@/services/correoService'

const props = defineProps<{
  provinceCode: string
  postalCode: string
  modelValue: CorreoBranch | null
  manualName: string
}>()

const emit = defineEmits<{
  (e: 'update:modelValue', branch: CorreoBranch | null): void
  (e: 'update:manualName', name: string): void
}>()

const SEARCH_DELAY_MS = 350
const MIN_QUERY_LENGTH = 3

const typedQuery = ref('')
const queryEdited = ref(false)
const results = ref<CorreoBranch[]>([])
const total = ref(0)
const loading = ref(false)
const failed = ref(false)
const manualMode = ref(false)

// Mientras la persona no escriba nada, buscamos con el código postal que ya cargó arriba.
const postalDigits = computed(() => props.postalCode.match(/\d{4}/)?.[0] ?? '')
const query = computed(() => (queryEdited.value ? typedQuery.value : postalDigits.value).trim())
const canSearch = computed(() => props.provinceCode !== '' && query.value.length >= MIN_QUERY_LENGTH)

let timer: ReturnType<typeof setTimeout> | undefined
let requestId = 0

async function runSearch() {
  const current = ++requestId
  loading.value = true
  failed.value = false
  try {
    const result = await searchBranches(props.provinceCode, query.value)
    if (current !== requestId) return
    results.value = result.branches
    total.value = result.total
  } catch {
    if (current !== requestId) return
    results.value = []
    total.value = 0
    failed.value = true
    manualMode.value = true
  } finally {
    if (current === requestId) loading.value = false
  }
}

watch([() => props.provinceCode, query], () => {
  clearTimeout(timer)
  requestId++
  results.value = []
  total.value = 0
  loading.value = false
  if (props.modelValue || manualMode.value || !canSearch.value) return
  timer = setTimeout(runSearch, SEARCH_DELAY_MS)
})

onBeforeUnmount(() => clearTimeout(timer))

function onQueryInput(event: Event) {
  typedQuery.value = (event.target as HTMLInputElement).value
  queryEdited.value = true
}

function select(branch: CorreoBranch) {
  emit('update:modelValue', branch)
}

function change() {
  emit('update:modelValue', null)
  if (canSearch.value) timer = setTimeout(runSearch, 0)
}

function useManual() {
  clearTimeout(timer)
  requestId++
  manualMode.value = true
}

function useList() {
  manualMode.value = false
  failed.value = false
  emit('update:manualName', '')
  if (canSearch.value) timer = setTimeout(runSearch, 0)
}
</script>

<template>
  <div>
    <label class="mb-1 block text-xs text-neutral-500">Sucursal de Correo Argentino donde retirás</label>

    <div v-if="modelValue" class="flex items-start justify-between gap-3 rounded border border-maroon bg-maroon-tint px-4 py-3 text-sm">
      <div>
        <p class="font-medium">{{ modelValue.name }}</p>
        <p class="text-neutral-600">{{ modelValue.address }}, {{ modelValue.city }} ({{ modelValue.postalCode }})</p>
        <p v-if="modelValue.hours" class="mt-0.5 text-xs text-neutral-500">{{ modelValue.hours }}</p>
      </div>
      <button type="button" class="shrink-0 text-xs text-neutral-500 underline hover:text-maroon" @click="change">
        Cambiar
      </button>
    </div>

    <div v-else-if="manualMode">
      <p v-if="failed" class="mb-2 text-xs text-neutral-500">
        No pudimos cargar la lista de sucursales ahora. Escribí el nombre y la dirección de la sucursal de Correo
        Argentino donde querés retirar y la confirmamos con vos.
      </p>
      <input
        :value="manualName"
        type="text"
        placeholder="Ej: Sucursal La Plata, Av. 51 456"
        class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
        @input="emit('update:manualName', ($event.target as HTMLInputElement).value)"
      />
      <button v-if="!failed" type="button" class="mt-2 text-xs text-neutral-500 underline hover:text-maroon" @click="useList">
        Buscar en la lista de sucursales
      </button>
    </div>

    <div v-else>
      <p v-if="!provinceCode" class="rounded border border-dashed border-neutral-300 px-3 py-2 text-xs text-neutral-500">
        Elegí primero tu provincia para ver las sucursales.
      </p>
      <template v-else>
        <input
          :value="queryEdited ? typedQuery : postalDigits"
          type="text"
          inputmode="search"
          placeholder="Tu localidad, código postal o calle"
          class="w-full rounded border border-neutral-300 px-3 py-2 text-sm focus:border-maroon focus:outline-none"
          @input="onQueryInput"
        />

        <p v-if="loading" class="mt-2 text-xs text-neutral-500">Buscando sucursales…</p>
        <p v-else-if="!canSearch" class="mt-2 text-xs text-neutral-500">
          Escribí tu localidad o código postal para ver las sucursales cercanas.
        </p>
        <p v-else-if="results.length === 0" class="mt-2 text-xs text-neutral-500">
          No encontramos sucursales con esa búsqueda. Probá con otra localidad o con el código postal.
        </p>

        <ul v-else class="mt-2 max-h-72 divide-y divide-neutral-200 overflow-y-auto rounded border border-neutral-300 bg-white">
          <li v-for="branch in results" :key="branch.code">
            <button
              type="button"
              class="flex w-full flex-col gap-0.5 px-4 py-2.5 text-left text-sm hover:bg-maroon-tint"
              @click="select(branch)"
            >
              <span class="font-medium">{{ branch.name }}</span>
              <span class="text-neutral-600">{{ branch.address }}, {{ branch.city }} ({{ branch.postalCode }})</span>
              <span v-if="branch.hours" class="text-xs text-neutral-500">{{ branch.hours }}</span>
            </button>
          </li>
        </ul>
        <p v-if="!loading && total > results.length" class="mt-1 text-xs text-neutral-500">
          Mostrando {{ results.length }} de {{ total }}. Afiná la búsqueda para ver otras.
        </p>

        <button type="button" class="mt-2 text-xs text-neutral-500 underline hover:text-maroon" @click="useManual">
          No encuentro mi sucursal: escribirla a mano
        </button>
      </template>
    </div>
  </div>
</template>
