<script setup lang="ts">
import Footer from '@/components/Footer.vue'
import SearchBar from '@/components/SearchBar.vue'
</script>

<template>
  <div class="flex min-h-screen flex-col bg-white text-neutral-900">
    <header class="border-b border-neutral-200">
      <nav class="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-4 px-6 py-4">
        <RouterLink to="/" class="text-lg font-semibold tracking-wide">Larks Records</RouterLink>
        <SearchBar class="order-3 w-full sm:order-2 sm:w-auto sm:flex-1" />
        <div class="order-2 flex gap-6 text-sm sm:order-3">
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
