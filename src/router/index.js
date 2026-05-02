import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/',
    component: () => import('../pages/HomePage.vue'),
    meta: { title: 'Accueil' }
  },
  {
    path: '/services',
    component: () => import('../pages/ServicesPage.vue'),
    meta: { title: 'Nos Services' }
  },
  {
    path: '/realisations',
    component: () => import('../pages/RealisationsPage.vue'),
    meta: { title: 'Nos Réalisations' }
  },
  {
    path: '/a-propos',
    component: () => import('../pages/AboutPage.vue'),
    meta: { title: 'À Propos' }
  },
  {
    path: '/contact',
    component: () => import('../pages/ContactPage.vue'),
    meta: { title: 'Contact & Devis' }
  }
]

export const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior(to, _from, savedPosition) {
    if (savedPosition) return savedPosition
    if (to.hash)       return { el: to.hash, behavior: 'smooth' }
    return { top: 0, behavior: 'smooth' }
  }
})

router.beforeEach((to) => {
  document.title = `${to.meta.title ? to.meta.title + ' — ' : ''}Plomberie du Sud`
})
