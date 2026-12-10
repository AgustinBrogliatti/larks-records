<script setup lang="ts">
import ClosureBanner from '@/components/ClosureBanner.vue'
import Footer from '@/components/Footer.vue'
import SearchBar from '@/components/SearchBar.vue'
import WhatsAppFloatingButton from '@/components/WhatsAppFloatingButton.vue'
import { onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import { useSiteStore } from '@/stores/site'
import { useStickerStockStore } from '@/stores/stickerStock'

const cartStore = useCartStore()
const route = useRoute()
const siteStore = useSiteStore()
const stickerStock = useStickerStockStore()

// Lee si hay un cierre de compras programado (feria, evento) y lo mantiene al día.
onMounted(() => {
  siteStore.start()
  stickerStock.fetch()
})
</script>

<template>
  <div class="flex min-h-screen flex-col bg-white text-neutral-900">
    <header class="border-b border-neutral-200">
      <nav class="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-4 px-6 py-3">
        <RouterLink to="/" class="shrink-0">
          <img src="/logo.png" alt="Larks Records" class="h-16 w-auto" />
        </RouterLink>
        <SearchBar class="order-3 w-full sm:order-2 sm:w-auto sm:flex-1" />
        <div class="order-2 flex flex-wrap items-center gap-x-6 gap-y-2 text-sm sm:order-3">
          <RouterLink
            to="/"
            class="hover:text-maroon [&.router-link-exact-active]:font-semibold [&.router-link-exact-active]:text-maroon"
          >
            Inicio
          </RouterLink>
          <RouterLink
            to="/catalogo"
            class="hover:text-maroon [&.router-link-exact-active]:font-semibold [&.router-link-exact-active]:text-maroon"
          >
            Catálogo
          </RouterLink>
          <RouterLink
            to="/a-pedido"
            class="hover:text-maroon [&.router-link-exact-active]:font-semibold [&.router-link-exact-active]:text-maroon"
          >
            Catálogo a Pedido
          </RouterLink>
          <RouterLink
            to="/stickers"
            class="hover:text-maroon [&.router-link-exact-active]:font-semibold [&.router-link-exact-active]:text-maroon"
          >
            Stickers
          </RouterLink>
          <RouterLink
            to="/cotizar-envio"
            class="hover:text-maroon [&.router-link-exact-active]:font-semibold [&.router-link-exact-active]:text-maroon"
          >
            Cotizar envío
          </RouterLink>
          <RouterLink
            to="/carrito"
            class="relative flex items-center hover:text-maroon [&.router-link-exact-active]:text-maroon"
            aria-label="Carrito"
          >
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" class="h-5 w-5">
              <path
                d="M3 4h2l.4 2M7 13h10l3-7H6.4M7 13 5.4 6M7 13l-1.5 5H17M9 20a1 1 0 1 0 0-2 1 1 0 0 0 0 2Zm8 0a1 1 0 1 0 0-2 1 1 0 0 0 0 2Z"
                stroke-linecap="round"
                stroke-linejoin="round"
              />
            </svg>
            <span
              v-if="cartStore.itemCount > 0"
              class="absolute -right-2 -top-2 flex h-4 min-w-[1rem] items-center justify-center rounded-full bg-maroon px-1 text-[10px] font-semibold text-white"
            >
              {{ cartStore.itemCount }}
            </span>
          </RouterLink>
        </div>
      </nav>
    </header>

    <ClosureBanner />

    <main class="flex-1">
      <RouterView />
    </main>

    <Footer />
    <WhatsAppFloatingButton :raised="route.name === 'checkout'" />
  </div>
</template>
