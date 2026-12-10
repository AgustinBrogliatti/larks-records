<script setup lang="ts">
import { ref } from 'vue'

// Imagen con zoom al pasar el mouse: se agranda y sigue al cursor. Solo con mouse —
// en el celular (touch) la imagen queda como está y no interfiere con el scroll.
defineProps<{ src: string; alt: string }>()

const ZOOM = 2.4
const zoomed = ref(false)
const origin = ref('50% 50%')

function onMove(event: PointerEvent) {
  if (event.pointerType !== 'mouse') return
  const rect = (event.currentTarget as HTMLElement).getBoundingClientRect()
  const x = Math.min(100, Math.max(0, ((event.clientX - rect.left) / rect.width) * 100))
  const y = Math.min(100, Math.max(0, ((event.clientY - rect.top) / rect.height) * 100))
  origin.value = `${x}% ${y}%`
  zoomed.value = true
}

function onLeave() {
  zoomed.value = false
}
</script>

<template>
  <div
    class="aspect-square w-full overflow-hidden rounded"
    :class="zoomed ? 'cursor-zoom-in' : ''"
    @pointermove="onMove"
    @pointerleave="onLeave"
  >
    <img
      :src="src"
      :alt="alt"
      draggable="false"
      class="h-full w-full object-cover transition-transform duration-150 ease-out motion-reduce:transition-none"
      :style="{ transformOrigin: origin, transform: zoomed ? `scale(${ZOOM})` : 'scale(1)' }"
    />
  </div>
</template>
