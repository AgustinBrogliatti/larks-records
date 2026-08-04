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
  ],
})

export default router
