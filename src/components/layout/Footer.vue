<template>
  <!-- Emergency strip -->
  <div class="bg-orange-500 py-3">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-3 text-white">
      <div class="flex items-center gap-2 font-semibold text-sm sm:text-base">
        <svg class="w-5 h-5 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round"
            d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
        </svg>
        Urgence plomberie 24h/7j — Intervention rapide garantie
      </div>
      <a href="tel:+33491101010"
        class="bg-white text-orange-600 font-bold px-5 py-1.5 rounded-full text-sm hover:bg-orange-50 transition-colors whitespace-nowrap">
        Appel d'urgence
      </a>
    </div>
  </div>

  <footer class="bg-navy text-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-10">

        <!-- Brand -->
        <div>
          <RouterLink to="/" class="flex items-center gap-3 mb-5">
            <div class="w-10 h-10 rounded-xl bg-orange-500 flex items-center justify-center flex-shrink-0">
              <svg class="w-5 h-5 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round"
                  d="M11.42 15.17L17.25 21A2.652 2.652 0 0021 17.25l-5.877-5.877M11.42 15.17l2.496-3.03c.317-.384.74-.626 1.208-.766M11.42 15.17l-4.655 5.653a2.548 2.548 0 11-3.586-3.586l6.837-5.63m5.108-.233c.55-.164 1.163-.188 1.743-.14a4.5 4.5 0 004.486-6.336l-3.276 3.277a3.004 3.004 0 01-2.25-2.25l3.276-3.276a4.5 4.5 0 00-6.336 4.486c.091 1.076-.071 2.264-.904 2.95l-.102.085m-1.745 1.437L5.909 7.5H4.5L2.25 3.75l1.5-1.5L7.5 4.5v1.409l4.26 4.26m-1.745 1.437l1.745-1.437m6.615 8.206L15.75 15.75M4.867 19.125h.008v.008h-.008v-.008z" />
              </svg>
            </div>
            <div class="leading-none">
              <div class="font-extrabold text-xl">Plomberie</div>
              <div class="font-extrabold text-xl text-orange-400 -mt-0.5">du Sud</div>
            </div>
          </RouterLink>
          <p class="text-blue-200 text-sm leading-relaxed mb-5">
            Votre expert plombier en région PACA depuis 1982. Qualité, rapidité et confiance sur chaque intervention.
          </p>
          <div class="flex gap-2">
            <a href="#" aria-label="Facebook"
              class="w-9 h-9 rounded-lg bg-white/10 hover:bg-white/20 flex items-center justify-center transition-colors">
              <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
                <path d="M18 2h-3a5 5 0 00-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 011-1h3z" />
              </svg>
            </a>
            <a href="#" aria-label="Instagram"
              class="w-9 h-9 rounded-lg bg-white/10 hover:bg-white/20 flex items-center justify-center transition-colors">
              <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <rect x="2" y="2" width="20" height="20" rx="5" ry="5"/>
                <path d="M16 11.37A4 4 0 1112.63 8 4 4 0 0116 11.37z"/>
                <line x1="17.5" y1="6.5" x2="17.51" y2="6.5"/>
              </svg>
            </a>
          </div>
        </div>

        <!-- Navigation -->
        <div>
          <h3 class="font-bold text-base mb-4 text-white">Navigation</h3>
          <ul class="space-y-2.5">
            <li v-for="link in footerLinks" :key="link.to">
              <RouterLink :to="link.to"
                class="text-blue-200 hover:text-white text-sm transition-colors flex items-center gap-1.5 group">
                <svg class="w-3.5 h-3.5 text-orange-400 group-hover:translate-x-0.5 transition-transform" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                </svg>
                {{ link.label }}
              </RouterLink>
            </li>
          </ul>
        </div>

        <!-- Services -->
        <div>
          <h3 class="font-bold text-base mb-4 text-white">Nos services</h3>
          <ul class="space-y-2.5">
            <li v-for="service in footerServices" :key="service">
              <RouterLink to="/services"
                class="text-blue-200 hover:text-white text-sm transition-colors flex items-center gap-1.5 group">
                <svg class="w-3.5 h-3.5 text-orange-400 flex-shrink-0 group-hover:translate-x-0.5 transition-transform" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                </svg>
                {{ service }}
              </RouterLink>
            </li>
          </ul>
        </div>

        <!-- Contact -->
        <div>
          <h3 class="font-bold text-base mb-4 text-white">Contact</h3>
          <ul class="space-y-3 text-sm">
            <li class="flex items-start gap-3 text-blue-200">
              <svg class="w-5 h-5 text-orange-400 mt-0.5 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
              <span>12 Rue des Artisans<br>13000 Marseille</span>
            </li>
            <li class="flex items-center gap-3">
              <svg class="w-5 h-5 text-orange-400 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
              </svg>
              <a href="tel:+33491101010" class="text-blue-200 hover:text-white transition-colors">04 91 10 10 10</a>
            </li>
            <li class="flex items-center gap-3">
              <svg class="w-5 h-5 text-orange-400 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
              </svg>
              <a href="mailto:contact@plomberie-du-sud.fr" class="text-blue-200 hover:text-white transition-colors text-xs break-all">
                contact@plomberie-du-sud.fr
              </a>
            </li>
            <li class="flex items-start gap-3 text-blue-200">
              <svg class="w-5 h-5 text-orange-400 mt-0.5 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <span>Lun–Ven : 8h–19h<br>Samedi : 8h–17h<br><span class="text-orange-300 font-medium">Urgences : 24h/7j</span></span>
            </li>
          </ul>
        </div>
      </div>
    </div>

    <!-- Bottom bar -->
    <div class="border-t border-white/10">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-5 flex flex-col sm:flex-row items-center justify-between gap-3 text-sm text-blue-300">
        <span>© {{ new Date().getFullYear() }} Plomberie du Sud. Tous droits réservés.</span>
        <div class="flex gap-4">
          <a href="#" class="hover:text-white transition-colors">Mentions légales</a>
          <a href="#" class="hover:text-white transition-colors">Confidentialité</a>
          <a href="#" class="hover:text-white transition-colors">CGV</a>
        </div>
      </div>
    </div>
  </footer>
</template>

<script setup>
const footerLinks = [
  { to: '/',            label: 'Accueil' },
  { to: '/services',    label: 'Nos services' },
  { to: '/realisations',label: 'Réalisations' },
  { to: '/a-propos',    label: 'À propos' },
  { to: '/contact',     label: 'Contact & Devis' },
]

const footerServices = [
  'Dépannage urgence 24h/7j',
  'Installation sanitaire',
  'Rénovation salle de bain',
  'Chauffage & chaudière',
  'Détection de fuites',
  'Entretien & maintenance',
]
</script>
