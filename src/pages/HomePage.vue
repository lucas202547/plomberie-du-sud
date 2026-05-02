<template>
  <div>
    <!-- ===== HERO ===== -->
    <section class="relative min-h-screen flex items-center overflow-hidden bg-navy">
      <!-- Grid pattern overlay -->
      <div class="absolute inset-0 opacity-[0.04]"
        style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 40px 40px;">
      </div>
      <!-- Gradient -->
      <div class="absolute inset-0 bg-gradient-to-br from-navy via-navy-700 to-navy-900"></div>
      <!-- Decorative arc -->
      <div class="absolute -right-40 -top-40 w-[600px] h-[600px] rounded-full bg-orange-500/5 border border-orange-500/10"></div>
      <div class="absolute -right-20 -top-20 w-[400px] h-[400px] rounded-full bg-orange-500/5 border border-orange-500/10"></div>

      <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-24 pt-36 w-full">
        <div class="grid lg:grid-cols-2 gap-12 lg:gap-20 items-center">

          <!-- Left: Copy -->
          <div class="text-white">
            <div class="inline-flex items-center gap-2 bg-orange-500/20 border border-orange-500/30 text-orange-300 px-4 py-2 rounded-full text-sm font-medium mb-7">
              <span class="w-2 h-2 bg-orange-400 rounded-full animate-pulse"></span>
              Disponible 24h/7j — Urgences prises en charge
            </div>

            <h1 class="text-4xl sm:text-5xl lg:text-[3.5rem] font-extrabold leading-[1.1] mb-6">
              Votre Expert<br>
              <span class="text-orange-400">Plomberie</span><br>
              dans le Sud
            </h1>

            <p class="text-lg text-blue-200 leading-relaxed mb-10 max-w-lg">
              Dépannage d'urgence, installation complète, rénovation — Interventions rapides et soignées dans toute la région PACA depuis 1982.
            </p>

            <div class="flex flex-col sm:flex-row gap-4">
              <RouterLink to="/contact" class="btn-primary text-base px-8 py-4">
                Demander un devis gratuit
              </RouterLink>
              <a href="tel:+33491101010" class="btn-outline-white text-base px-8 py-4">
                <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round"
                    d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
                </svg>
                04 91 10 10 10
              </a>
            </div>
          </div>

          <!-- Right: Feature card -->
          <div class="hidden lg:block">
            <div class="bg-white/10 backdrop-blur-sm rounded-2xl p-8 border border-white/15 space-y-5">
              <h3 class="text-white font-bold text-xl mb-2">Pourquoi nous choisir ?</h3>
              <div v-for="feat in heroFeatures" :key="feat.label" class="flex items-center gap-4">
                <div class="w-12 h-12 rounded-xl bg-orange-500 flex items-center justify-center flex-shrink-0 text-xl">
                  {{ feat.icon }}
                </div>
                <div>
                  <div class="text-white font-semibold">{{ feat.label }}</div>
                  <div class="text-blue-300 text-sm">{{ feat.desc }}</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Scroll hint -->
      <div class="absolute bottom-8 left-1/2 -translate-x-1/2 animate-bounce">
        <svg class="w-6 h-6 text-white/40" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
        </svg>
      </div>
    </section>

    <!-- ===== TRUST STRIP ===== -->
    <section class="bg-white border-b border-gray-100 py-7">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
          <div v-for="badge in trustBadges" :key="badge.label" class="flex items-center gap-3">
            <div class="w-11 h-11 rounded-xl bg-blue-50 flex items-center justify-center flex-shrink-0 text-xl">
              {{ badge.icon }}
            </div>
            <div>
              <div class="text-sm font-bold text-navy">{{ badge.label }}</div>
              <div class="text-xs text-gray-500">{{ badge.desc }}</div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===== SERVICES PREVIEW ===== -->
    <section class="py-20 bg-gray-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-14">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Ce que nous faisons</div>
          <h2 class="text-3xl md:text-4xl font-extrabold text-navy">Nos Services de Plomberie</h2>
          <p class="mt-4 text-lg text-gray-500 max-w-2xl mx-auto">
            De l'urgence à la rénovation complète, nous intervenons pour tous vos besoins.
          </p>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          <div
            v-for="s in services"
            :key="s.title"
            class="bg-white rounded-2xl p-7 border border-gray-100 shadow-sm hover:shadow-md hover:-translate-y-1 transition-all duration-200 group"
          >
            <div class="w-14 h-14 rounded-xl bg-blue-50 group-hover:bg-navy flex items-center justify-center mb-5 text-2xl transition-colors">
              {{ s.icon }}
            </div>
            <h3 class="text-lg font-bold text-navy mb-2">{{ s.title }}</h3>
            <p class="text-gray-500 text-sm leading-relaxed mb-5">{{ s.desc }}</p>
            <RouterLink to="/services"
              class="text-orange-500 hover:text-orange-600 font-semibold text-sm flex items-center gap-1 group-hover:gap-2 transition-all">
              En savoir plus
              <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2.5">
                <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
              </svg>
            </RouterLink>
          </div>
        </div>

        <div class="text-center mt-12">
          <RouterLink to="/services" class="btn-secondary">
            Voir tous nos services
          </RouterLink>
        </div>
      </div>
    </section>

    <!-- ===== STATS ===== -->
    <section class="py-16 bg-navy">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-2 lg:grid-cols-4 gap-8 text-center">
          <div v-for="stat in stats" :key="stat.label">
            <div class="text-4xl md:text-5xl font-extrabold text-orange-400 mb-1">{{ stat.value }}</div>
            <div class="text-white font-semibold">{{ stat.label }}</div>
            <div class="text-blue-300 text-sm mt-0.5">{{ stat.desc }}</div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===== ABOUT TEASER ===== -->
    <section class="py-20 bg-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid lg:grid-cols-2 gap-16 items-center">

          <div class="relative">
            <div class="bg-gradient-to-br from-navy to-navy-700 rounded-2xl aspect-[4/3] flex flex-col items-center justify-center text-white gap-4 overflow-hidden">
              <!-- decorative circles -->
              <div class="absolute -top-12 -right-12 w-48 h-48 bg-orange-500/10 rounded-full"></div>
              <div class="absolute -bottom-12 -left-12 w-48 h-48 bg-orange-500/10 rounded-full"></div>
              <div class="text-6xl relative z-10">🔧</div>
              <div class="text-center relative z-10">
                <div class="text-2xl font-extrabold">Expert depuis 1982</div>
                <div class="text-blue-300 mt-1">Service professionnel et fiable</div>
              </div>
            </div>
            <div class="absolute -bottom-5 -right-5 bg-orange-500 rounded-2xl p-5 text-white shadow-xl">
              <div class="text-3xl font-extrabold">40+</div>
              <div class="text-sm font-medium leading-tight">années<br>d'expertise</div>
            </div>
          </div>

          <div>
            <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Qui sommes-nous</div>
            <h2 class="text-3xl md:text-4xl font-extrabold text-navy mb-6">
              Une entreprise familiale à votre service
            </h2>
            <p class="text-gray-500 leading-relaxed mb-6">
              Fondée en 1982, Plomberie du Sud est une entreprise familiale spécialisée dans tous les travaux de plomberie dans la région PACA. Notre équipe de techniciens certifiés intervient rapidement et efficacement pour tous vos besoins, des plus simples aux plus complexes.
            </p>
            <ul class="space-y-3 mb-8">
              <li v-for="point in aboutPoints" :key="point" class="flex items-center gap-3">
                <div class="w-6 h-6 rounded-full bg-green-100 flex items-center justify-center flex-shrink-0">
                  <svg class="w-3.5 h-3.5 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="3">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
                  </svg>
                </div>
                <span class="text-gray-700 font-medium text-sm">{{ point }}</span>
              </li>
            </ul>
            <RouterLink to="/a-propos" class="btn-primary">
              En savoir plus sur nous
            </RouterLink>
          </div>
        </div>
      </div>
    </section>

    <!-- ===== TESTIMONIALS ===== -->
    <section class="py-20 bg-gray-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-14">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Avis clients</div>
          <h2 class="text-3xl md:text-4xl font-extrabold text-navy">Ce que disent nos clients</h2>
          <div class="flex items-center justify-center gap-1 mt-4">
            <svg v-for="i in 5" :key="i" class="w-6 h-6 text-yellow-400" fill="currentColor" viewBox="0 0 20 20">
              <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
            </svg>
            <span class="ml-2 text-gray-700 font-semibold">4,9 / 5 sur Google</span>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div
            v-for="t in testimonials"
            :key="t.name"
            class="bg-white rounded-2xl p-7 border border-gray-100 shadow-sm"
          >
            <div class="flex gap-0.5 mb-4">
              <svg v-for="i in 5" :key="i" class="w-5 h-5 text-yellow-400" fill="currentColor" viewBox="0 0 20 20">
                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
              </svg>
            </div>
            <blockquote class="text-gray-600 leading-relaxed mb-5 italic text-sm">
              "{{ t.text }}"
            </blockquote>
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 rounded-full bg-navy flex items-center justify-center text-white font-bold text-sm flex-shrink-0">
                {{ t.initials }}
              </div>
              <div>
                <div class="font-semibold text-gray-900 text-sm">{{ t.name }}</div>
                <div class="text-gray-400 text-xs">{{ t.location }}</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===== CTA BANNER ===== -->
    <section class="py-20 bg-orange-500">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center text-white">
        <h2 class="text-3xl md:text-4xl font-extrabold mb-4">Besoin d'un plombier ?</h2>
        <p class="text-xl text-orange-100 mb-10 max-w-xl mx-auto">
          Urgence ou projet planifié — nous sommes là 24h/7j. Devis gratuit et sans engagement.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <a href="tel:+33491101010"
            class="inline-flex items-center justify-center gap-2 bg-white text-orange-600 hover:bg-orange-50 font-bold px-8 py-4 rounded-xl shadow-lg transition-colors">
            <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round"
                d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
            </svg>
            Appeler maintenant
          </a>
          <RouterLink to="/contact"
            class="inline-flex items-center justify-center gap-2 bg-transparent border-2 border-white text-white hover:bg-white/10 font-bold px-8 py-4 rounded-xl transition-colors">
            Demander un devis
          </RouterLink>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
const heroFeatures = [
  { icon: '⚡', label: 'Intervention rapide',  desc: 'Dépannage en moins de 2 heures' },
  { icon: '🏆', label: 'Certifié RGE',          desc: 'Garantie décennale incluse' },
  { icon: '💰', label: 'Devis 100% gratuit',    desc: 'Transparence tarifaire totale' },
  { icon: '⭐', label: '98% satisfaction',      desc: '2 500+ clients satisfaits' },
]

const trustBadges = [
  { icon: '🛡️', label: 'RGE Certifié',       desc: 'Artisan qualifié' },
  { icon: '✅', label: 'Garantie 10 ans',    desc: 'Assurance décennale' },
  { icon: '📋', label: 'Devis Gratuit',      desc: 'Sans engagement' },
  { icon: '⏱️', label: 'Intervention 2h',   desc: 'Urgences 24h/7j' },
]

const services = [
  { icon: '🚨', title: "Dépannage d'urgence",       desc: "Intervention en moins de 2h pour vos urgences : fuite, canalisation bouchée, dégât des eaux." },
  { icon: '🛁', title: 'Installation sanitaire',    desc: "Installation complète de salles de bain, WC, douches, baignoires et lavabos." },
  { icon: '🏠', title: 'Rénovation salle de bain',  desc: "Transformation complète : carrelage, douche italienne, meuble vasque, robinetterie." },
  { icon: '🔥', title: 'Chauffage & Chaudière',     desc: "Installation, remplacement et entretien de chaudières gaz, fioul et pompes à chaleur." },
  { icon: '🔍', title: 'Détection de fuites',       desc: "Recherche et localisation de fuites cachées par caméra thermique, sans destruction." },
  { icon: '🔩', title: 'Entretien & maintenance',   desc: "Contrats d'entretien annuel pour prévenir les pannes et optimiser vos installations." },
]

const stats = [
  { value: '40+',   label: "Années d'expérience", desc: 'Depuis 1982' },
  { value: '2500+', label: 'Chantiers réalisés',   desc: 'Clients satisfaits' },
  { value: '98%',   label: 'Satisfaction client',  desc: 'Avis Google' },
  { value: '< 2h',  label: "Délai d'intervention", desc: 'Urgences comprises' },
]

const aboutPoints = [
  'Artisans certifiés et assurés',
  'Matériaux de qualité professionnelle',
  'Délais respectés à chaque chantier',
  'Devis transparent et détaillé',
  'Service après-vente réactif',
]

const testimonials = [
  {
    name: 'Sophie M.', initials: 'SM', location: 'Marseille 13ème',
    text: "Intervention très rapide pour une fuite sous l'évier. Technicien professionnel et propre. Prix raisonnable. Je recommande vivement !"
  },
  {
    name: 'Laurent B.', initials: 'LB', location: 'Aix-en-Provence',
    text: "Rénovation complète de ma salle de bain, le résultat est magnifique. Équipe sérieuse, délais respectés, travail impeccable."
  },
  {
    name: 'Marie T.', initials: 'MT', location: 'Toulon',
    text: "Appel le dimanche soir pour une urgence, intervention en moins d'une heure. Service exceptionnel, merci à toute l'équipe !"
  },
]
</script>
