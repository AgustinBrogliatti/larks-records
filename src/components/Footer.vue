<script setup lang="ts">
import { STORE_CONFIG } from '@/config/store'

const year = new Date().getFullYear()
</script>

<template>
  <footer class="bg-neutral-950 text-white">
    <div class="mx-auto grid max-w-6xl gap-10 px-6 py-14 sm:grid-cols-2 md:grid-cols-4">
      <div>
        <p class="text-lg font-semibold tracking-wide">{{ STORE_CONFIG.storeName }}</p>
        <p class="mt-3 max-w-xs text-sm text-neutral-400">{{ STORE_CONFIG.aboutBlurb }}</p>
        <div class="mt-5 flex gap-4">
          <a
            :href="STORE_CONFIG.instagramUrl"
            target="_blank"
            rel="noopener noreferrer"
            aria-label="Instagram"
            class="text-neutral-400 transition hover:text-white"
          >
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" class="h-5 w-5">
              <rect x="3" y="3" width="18" height="18" rx="5" />
              <circle cx="12" cy="12" r="4" />
              <circle cx="17.2" cy="6.8" r="0.6" fill="currentColor" stroke="none" />
            </svg>
          </a>
          <a
            :href="STORE_CONFIG.facebookUrl"
            target="_blank"
            rel="noopener noreferrer"
            aria-label="Facebook"
            class="text-neutral-400 transition hover:text-white"
          >
            <svg viewBox="0 0 24 24" fill="currentColor" class="h-5 w-5">
              <path
                d="M13.5 21v-7.6h2.6l.4-3h-3v-1.9c0-.87.24-1.46 1.5-1.46h1.6V4.35C15.9 4.24 15 4.16 13.96 4.16c-2.16 0-3.64 1.32-3.64 3.74v2.1H7.7v3h2.62V21h3.18Z"
              />
            </svg>
          </a>
        </div>
      </div>

      <div>
        <p class="text-sm font-semibold uppercase tracking-wide text-neutral-300">Quiénes somos</p>
        <p class="mt-3 max-w-xs text-sm text-neutral-400">
          Somos una disquería especializada en música, con un catálogo curado de discos nuevos y
          usados. Cada vinilo se elige a mano.
        </p>
      </div>

      <div>
        <p class="text-sm font-semibold uppercase tracking-wide text-neutral-300">Contacto</p>
        <ul class="mt-3 space-y-2 text-sm text-neutral-400">
          <li>{{ STORE_CONFIG.whatsappDisplay }}</li>
          <li>
            <a :href="`mailto:${STORE_CONFIG.contactEmail}`" class="hover:text-white">{{
              STORE_CONFIG.contactEmail
            }}</a>
          </li>
        </ul>
      </div>

      <div>
        <p class="text-sm font-semibold uppercase tracking-wide text-neutral-300">Dirección</p>
        <p class="mt-3 max-w-xs text-sm text-neutral-400">{{ STORE_CONFIG.address }}</p>
      </div>
    </div>

    <div class="border-t border-neutral-800">
      <div class="mx-auto max-w-6xl px-6 py-5 text-xs text-neutral-500">
        © {{ year }} {{ STORE_CONFIG.storeName }}. Todos los derechos reservados.
      </div>
    </div>
  </footer>
</template>
