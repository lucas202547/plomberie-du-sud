<template>
  <nav
    :class="[
      'fixed top-0 left-0 right-0 z-50 transition-all duration-300',
      isScrolled || isMobileOpen ? 'bg-white shadow-lg' : 'bg-transparent'
    ]"
  >
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-20">

        <!-- Logo -->
        <RouterLink to="/" class="flex items-center gap-3" @click="closeMobile">
          <div
            :class="[
              'w-10 h-10 rounded-xl flex items-center justify-center flex-shrink-0 transition-colors',
              isScrolled ? 'bg-navy' : 'bg-orange-500'
            ]"
          >
            <svg class="w-5 h-5 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round"
                d="M11.42 15.17L17.25 21A2.652 2.652 0 0021 17.25l-5.877-5.877M11.42 15.17l2.496-3.03c.317-.384.74-.626 1.208-.766M11.42 15.17l-4.655 5.653a2.548 2.548 0 11-3.586-3.586l6.837-5.63m5.108-.233c.55-.164 1.163-.188 1.743-.14a4.5 4.5 0 004.486-6.336l-3.276 3.277a3.004 3.004 0 01-2.25-2.25l3.276-3.276a4.5 4.5 0 00-6.336 4.486c.091 1.076-.071 2.264-.904 2.95l-.102.085m-1.745 1.437L5.909 7.5H4.5L2.25 3.75l1.5-1.5L7.5 4.5v1.409l4.26 4.26m-1.745 1.437l1.745-1.437m6.615 8.206L15.75 15.75M4.867 19.125h.008v.008h-.008v-.008z" />
            </svg>
          </div>
          <div class="leading-none">
            <div :class="['font-extrabold text-xl', isScrolled ? 'text-navy' : 'text-white']">Plomberie</div>
            <div :class="['font-extrabold text-xl -mt-0.5', isScrolled ? 'text-orange-500' : 'text-orange-300']">du Sud</div>
          </div>
        </RouterLink>

        <!-- Desktop Nav -->
        <div class="hidden md:flex items-center gap-1">
          <RouterLink
            v-for="link in navLinks"
            :key="link.to"
            :to="link.to"
            :class="[
              'px-4 py-2 rounded-lg text-sm font-medium transition-all',
              isScrolled
                ? 'text-gray-700 hover:text-navy hover:bg-gray-100'
                : 'text-white/90 hover:text-white hover:bg-white/10'
            ]"
          >
            {{ link.label }}
          </RouterLink>
        </div>

        <!-- CTA + Phone -->
        <div class="hidden md:flex items-center gap-4">
          <a
            href="tel:+33491101010"
            :class="['flex items-center gap-2 text-sm font-semibold transition-colors', isScrolled ? 'text-navy' : 'text-white']"
          >
            <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round"
                d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
            </svg>
            04 91 10 10 10
          </a>
          <RouterLink to="/contact" class="btn-primary py-2.5 px-5 text-sm">
            Devis Gratuit
          </RouterLink>
        </div>

        <!-- Mobile burger -->
        <button
          @click="isMobileOpen = !isMobileOpen"
          :class="[
            'md:hidden p-2 rounded-lg transition-colors',
            isScrolled ? 'text-navy hover:bg-gray-100' : 'text-white hover:bg-white/10'
          ]"
          aria-label="Menu"
        >
          <svg v-if="!isMobileOpen" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
            <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
          </svg>
          <svg v-else class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
            <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Mobile Menu -->
    <Transition
      enter-active-class="transition-all duration-300 ease-out"
      enter-from-class="opacity-0 -translate-y-2"
      enter-to-class="opacity-100 translate-y-0"
      leave-active-class="transition-all duration-200 ease-in"
      leave-from-class="opacity-100 translate-y-0"
      leave-to-class="opacity-0 -translate-y-2"
    >
      <div v-if="isMobileOpen" class="md:hidden bg-white border-t border-gray-100 shadow-xl">
        <div class="max-w-7xl mx-auto px-4 py-4 space-y-1">
          <RouterLink
            v-for="link in navLinks"
            :key="link.to"
            :to="link.to"
            @click="closeMobile"
            class="block px-4 py-3 rounded-xl text-gray-700 hover:text-navy hover:bg-blue-50 font-medium transition-colors"
          >
            {{ link.label }}
          </RouterLink>
          <div class="pt-3 mt-3 border-t border-gray-100 space-y-2">
            <a
              href="tel:+33491101010"
              class="flex items-center gap-3 px-4 py-3 rounded-xl text-navy font-semibold hover:bg-blue-50 transition-colors"
            >
              <svg class="w-5 h-5 text-orange-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round"
                  d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
              </svg>
              Urgence — 04 91 10 10 10
            </a>
            <RouterLink to="/contact" @click="closeMobile" class="btn-primary w-full justify-center">
              Demander un devis gratuit
            </RouterLink>
          </div>
        </div>
      </div>
    </Transition>
  </nav>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'

const isScrolled   = ref(false)
const isMobileOpen = ref(false)

const navLinks = [
  { to: '/',            label: 'Accueil' },
  { to: '/services',    label: 'Services' },
  { to: '/realisations',label: 'Réalisations' },
  { to: '/a-propos',    label: 'À propos' },
  { to: '/contact',     label: 'Contact' },
]

function handleScroll() {
  isScrolled.value = window.scrollY > 60
}

function closeMobile() {
  isMobileOpen.value = false
}

onMounted(() => window.addEventListener('scroll', handleScroll, { passive: true }))
onUnmounted(() => window.removeEventListener('scroll', handleScroll))
</script>
