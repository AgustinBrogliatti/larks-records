<script setup lang="ts">
import { STORE_CONFIG } from '@/config/store'

// En el checkout hay una barra fija abajo (en celular): subimos el botón para que no la tape.
defineProps<{ raised?: boolean }>()
</script>

<template>
  <a
    :href="`https://wa.me/${STORE_CONFIG.whatsappNumber}`"
    target="_blank"
    rel="noopener noreferrer"
    aria-label="Escribinos por WhatsApp"
    :class="raised ? 'bottom-28 lg:bottom-5' : 'bottom-5'"
    class="fixed right-5 z-40 flex h-14 w-14 items-center justify-center rounded-full bg-[#25D366] text-white shadow-lg transition hover:scale-105 hover:shadow-xl"
  >
    <svg viewBox="0 0 32 32" fill="currentColor" class="h-8 w-8">
      <path
        d="M16.004 3C9.377 3 4 8.373 4 15c0 2.229.61 4.318 1.67 6.109L4 29l8.062-1.646A11.94 11.94 0 0 0 16.004 27C22.63 27 28 21.627 28 15S22.63 3 16.004 3Zm0 21.818a9.77 9.77 0 0 1-4.982-1.363l-.357-.212-4.784.977.99-4.66-.234-.372A9.78 9.78 0 0 1 5.2 15c0-5.965 4.848-10.818 10.804-10.818 5.957 0 10.805 4.853 10.805 10.818 0 5.965-4.848 10.818-10.805 10.818Zm5.928-8.1c-.324-.163-1.918-.947-2.215-1.055-.297-.109-.514-.163-.73.163-.216.325-.838 1.055-1.028 1.271-.19.217-.379.244-.703.082-.324-.163-1.368-.505-2.606-1.612-.963-.86-1.614-1.922-1.803-2.246-.19-.325-.02-.5.143-.663.147-.146.324-.38.487-.57.163-.19.216-.325.324-.542.108-.217.054-.407-.027-.57-.081-.163-.73-1.766-1-2.42-.263-.633-.53-.547-.73-.557l-.622-.011c-.216 0-.567.082-.865.407-.297.325-1.135 1.11-1.135 2.71 0 1.6 1.163 3.146 1.325 3.363.163.217 2.29 3.5 5.548 4.907.775.335 1.38.535 1.852.684.778.248 1.486.213 2.046.13.624-.093 1.918-.784 2.19-1.541.27-.758.27-1.407.19-1.542-.081-.135-.298-.217-.622-.38Z"
      />
    </svg>
  </a>
</template>
