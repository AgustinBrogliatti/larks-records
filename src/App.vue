<script setup lang="ts">
import Footer from '@/components/Footer.vue'
</script>

<template>
  <div class="flex min-h-screen flex-col bg-white text-neutral-900">
    <header class="border-b border-neutral-200">
      <nav class="mx-auto flex max-w-6xl items-center justify-between px-6 py-4">
        <RouterLink to="/" class="text-lg font-semibold tracking-wide">Larks Records</RouterLink>
        <div class="flex gap-6 text-sm">
          <RouterLink to="/" class="hover:underline">Inicio</RouterLink>
          <RouterLink to="/catalogo" class="hover:underline">Catálogo</RouterLink>
        </div>
      </nav>
    </header>

    <main class="flex-1">
      <RouterView />
    </main>

    <Footer />
  </div>
</template>
