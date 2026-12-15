import { createRouter, createWebHistory } from 'vue-router'
import { applySeo } from '@/lib/seo'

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
      meta: { title: 'Larks Records | Disquería virtual de vinilos en La Plata', description: 'Disquería virtual de La Plata especializada en krautrock, post-rock, electrónica, post-punk, indie y experimental. Vinilos nuevos y usados, envíos a todo el país y entregas en CABA.' },
      component: () => import('@/views/HomeView.vue'),
    },
    {
      path: '/catalogo',
      name: 'catalog',
      meta: { title: 'Catálogo de vinilos nuevos y usados | Larks Records', description: 'Todo el stock de Larks Records: vinilos de krautrock, post-rock, electrónica, post-punk, indie, ambient y más. Nuevos y usados, con envíos a todo el país.' },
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
      name: 'pre-order-catalog',
      meta: { title: 'Vinilos a pedido: encargá el disco que buscás | Larks Records', description: 'Catálogo de discos importados a pedido. Elegí el vinilo, consultá disponibilidad y reservalo con una seña. Larks Records, La Plata.' },
      component: () => import('@/views/PreOrderCatalogView.vue'),
    },
    {
      path: '/stickers',
      name: 'stickers',
      meta: { title: 'Stickers de bandas y discos | Larks Records', description: 'Stickers de bandas y discos de Larks Records. Llevate uno gratis con la compra de vinilos.' },
      component: () => import('@/views/StickersView.vue'),
    },
    {
      path: '/cotizar-envio',
      name: 'shipping-quote',
      meta: { title: 'Cotizar envío por Correo Argentino | Larks Records', description: 'Cotizá el costo de envío de tus vinilos a todo el país por Correo Argentino, a sucursal o a domicilio.' },
      component: () => import('@/views/ShippingQuoteView.vue'),
    },
    {
      path: '/carrito',
      name: 'cart',
      meta: { title: 'Carrito | Larks Records', noindex: true },
      component: () => import('@/views/CartView.vue'),
    },
    {
      path: '/checkout',
      name: 'checkout',
      meta: { title: 'Finalizar compra | Larks Records', noindex: true },
      component: () => import('@/views/CheckoutView.vue'),
    },
    {
      path: '/gracias',
      name: 'thank-you',
      meta: { title: 'Gracias por tu compra | Larks Records', noindex: true },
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
