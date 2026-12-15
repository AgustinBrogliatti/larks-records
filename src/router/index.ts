import { createRouter, createWebHistory } from 'vue-router'
import { applySeo } from '@/lib/seo'
import { PAGE_SEO } from '@/config/seoPages'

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
      meta: PAGE_SEO['/'],
      name: 'home',
      component: () => import('@/views/HomeView.vue'),
    },
    {
      path: '/catalogo',
      meta: PAGE_SEO['/catalogo'],
      name: 'catalog',
      component: () => import('@/views/CatalogView.vue'),
    },
    {
      // El slug es el nombre de la carpeta de fotos del disco (/discos/boards-of-canada-hi-scores).
      // Las URLs viejas con id numérico (/discos/412) siguen funcionando: la vista las redirige al slug.
      path: '/discos/:slug',
      name: 'record-detail',
      component: () => import('@/views/RecordDetailView.vue'),
      props: (route) => ({ slug: String(route.params.slug) }),
      // El título y la descripción de cada disco los fija la propia ficha cuando carga.
      meta: { seoFromView: true },
    },
    {
      path: '/a-pedido',
      meta: PAGE_SEO['/a-pedido'],
      name: 'pre-order-catalog',
      component: () => import('@/views/PreOrderCatalogView.vue'),
    },
    {
      path: '/stickers',
      meta: PAGE_SEO['/stickers'],
      name: 'stickers',
      component: () => import('@/views/StickersView.vue'),
    },
    {
      path: '/cotizar-envio',
      meta: PAGE_SEO['/cotizar-envio'],
      name: 'shipping-quote',
      component: () => import('@/views/ShippingQuoteView.vue'),
    },
    {
      path: '/carrito',
      meta: PAGE_SEO['/carrito'],
      name: 'cart',
      component: () => import('@/views/CartView.vue'),
    },
    {
      path: '/checkout',
      meta: PAGE_SEO['/checkout'],
      name: 'checkout',
      component: () => import('@/views/CheckoutView.vue'),
    },
    {
      path: '/gracias',
      meta: PAGE_SEO['/gracias'],
      name: 'thank-you',
      component: () => import('@/views/ThankYouView.vue'),
    },
  ],
})

// Título, descripción y canonical de las páginas fijas. La ficha de un disco se encarga de los suyos.
router.afterEach((to) => {
  if (to.meta.seoFromView) return
  const title = (to.meta.title as string | undefined) ?? 'Larks Records'
  const description =
    (to.meta.description as string | undefined) ?? 'Disquería virtual de vinilos en La Plata. Envíos a todo el país.'
  applySeo({ title, description, path: to.path, noindex: to.meta.noindex === true })
})

export default router
