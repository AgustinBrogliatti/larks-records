import { createRouter, createWebHistory } from 'vue-router'

// El navegador tiene su propio sistema de restauración de scroll (history.scrollRestoration
// = 'auto' por default) que compite con el nuestro: al navegar, "clampea" el scroll viejo
// al alto de la página nueva ANTES de que Vue termine de renderizar — por eso una página
// corta podía cargar scrolleada hasta el pie. Lo apagamos para que el scrollBehavior de
// abajo sea la única fuente de verdad.
if ('scrollRestoration' in window.history) {
  window.history.scrollRestoration = 'manual'
}

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  // Esperamos un tick a que el DOM esté listo (y las imágenes hayan reservado su alto)
  // antes de mover el scroll: si lo hacemos antes, la página todavía puede crecer y el
  // resultado queda desalineado.
  scrollBehavior(_to, _from, savedPosition) {
    return new Promise((resolve) => {
      setTimeout(() => {
        resolve(savedPosition ?? { top: 0 })
      }, 150)
    })
  },
  routes: [
    {
      path: '/',
      name: 'home',
      component: () => import('@/views/HomeView.vue'),
    },
    {
      path: '/catalogo',
      name: 'catalog',
      component: () => import('@/views/CatalogView.vue'),
    },
    {
      path: '/discos/:id',
      name: 'record-detail',
      component: () => import('@/views/RecordDetailView.vue'),
      props: (route) => ({ id: Number(route.params.id) }),
    },
    {
      path: '/a-pedido',
      name: 'pre-order-catalog',
      component: () => import('@/views/PreOrderCatalogView.vue'),
    },
    {
      path: '/stickers',
      name: 'stickers',
      component: () => import('@/views/StickersView.vue'),
    },
    {
      path: '/cotizar-envio',
      name: 'shipping-quote',
      component: () => import('@/views/ShippingQuoteView.vue'),
    },
    {
      path: '/carrito',
      name: 'cart',
      component: () => import('@/views/CartView.vue'),
    },
    {
      path: '/checkout',
      name: 'checkout',
      component: () => import('@/views/CheckoutView.vue'),
    },
    {
      path: '/gracias',
      name: 'thank-you',
      component: () => import('@/views/ThankYouView.vue'),
    },
  ],
})

export default router
