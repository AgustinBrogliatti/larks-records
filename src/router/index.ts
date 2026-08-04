import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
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
