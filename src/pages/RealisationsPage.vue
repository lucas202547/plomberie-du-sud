<template>
  <div>
    <!-- Page Header -->
    <div class="page-header relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-br from-navy via-navy-700 to-navy-900"></div>
      <div class="absolute inset-0 opacity-[0.04]"
        style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 40px 40px;">
      </div>
      <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-orange-400 font-semibold text-xs uppercase tracking-widest mb-3">Notre savoir-faire</div>
        <h1 class="text-4xl md:text-5xl font-extrabold mb-4">Nos Réalisations</h1>
        <p class="text-blue-200 text-lg max-w-xl mx-auto">
          Découvrez quelques-uns de nos projets récents réalisés dans toute la région PACA.
        </p>
        <nav class="flex justify-center gap-2 mt-6 text-sm" aria-label="Breadcrumb">
          <RouterLink to="/" class="text-blue-300 hover:text-white transition-colors">Accueil</RouterLink>
          <span class="text-blue-400">/</span>
          <span class="text-white font-medium">Réalisations</span>
        </nav>
      </div>
    </div>

    <!-- Filters -->
    <section class="bg-white border-b border-gray-100 sticky top-20 z-10">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex gap-2 overflow-x-auto scrollbar-none">
        <button
          v-for="cat in categories"
          :key="cat.value"
          @click="activeCategory = cat.value"
          :class="[
            'px-5 py-2 rounded-full text-sm font-semibold whitespace-nowrap transition-all',
            activeCategory === cat.value
              ? 'bg-navy text-white shadow-md'
              : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
          ]"
        >
          {{ cat.label }} <span class="ml-1 opacity-60">({{ cat.count }})</span>
        </button>
      </div>
    </section>

    <!-- Projects Grid -->
    <section class="py-16 bg-gray-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          <TransitionGroup name="fade">
            <div
              v-for="project in filteredProjects"
              :key="project.id"
              class="bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-lg border border-gray-100 transition-all duration-300 hover:-translate-y-1 group"
            >
              <!-- Visual -->
              <div
                class="relative h-52 flex items-end p-5"
                :style="{ background: `linear-gradient(135deg, ${project.color1} 0%, ${project.color2} 100%)` }"
              >
                <div class="absolute top-4 right-4 bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-white text-xs font-semibold">
                  {{ project.category }}
                </div>
                <div class="text-5xl absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 group-hover:scale-110 transition-transform">
                  {{ project.icon }}
                </div>
                <div class="relative z-10 bg-white/10 backdrop-blur-sm rounded-xl px-3 py-1.5">
                  <div class="text-white text-xs font-medium">{{ project.location }}</div>
                </div>
              </div>

              <!-- Info -->
              <div class="p-6">
                <h3 class="font-bold text-navy text-lg mb-1.5">{{ project.title }}</h3>
                <p class="text-gray-500 text-sm leading-relaxed mb-4">{{ project.desc }}</p>
                <div class="flex flex-wrap gap-2">
                  <span
                    v-for="tag in project.tags"
                    :key="tag"
                    class="px-2.5 py-1 bg-blue-50 text-navy text-xs font-medium rounded-lg"
                  >
                    {{ tag }}
                  </span>
                </div>
              </div>
            </div>
          </TransitionGroup>
        </div>

        <p v-if="filteredProjects.length === 0" class="text-center text-gray-400 py-20 text-lg">
          Aucun projet dans cette catégorie pour le moment.
        </p>
      </div>
    </section>

    <!-- Stats -->
    <section class="py-16 bg-white">
      <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-8 text-center">
          <div v-for="stat in projectStats" :key="stat.label">
            <div class="text-4xl font-extrabold text-orange-500 mb-1">{{ stat.value }}</div>
            <div class="text-gray-700 font-semibold text-sm">{{ stat.label }}</div>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA -->
    <section class="py-16 bg-navy text-white text-center">
      <div class="max-w-2xl mx-auto px-4">
        <h2 class="text-3xl font-extrabold mb-4">Votre projet, notre expertise</h2>
        <p class="text-blue-200 text-lg mb-8">
          Vous avez un projet similaire ? Contactez-nous pour un devis gratuit et personnalisé.
        </p>
        <RouterLink to="/contact" class="btn-primary text-base px-8 py-4">
          Demander un devis gratuit
        </RouterLink>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'

const activeCategory = ref('all')

const categories = [
  { value: 'all',          label: 'Tous les projets', count: 12 },
  { value: 'sdb',          label: 'Salle de bain',    count: 5  },
  { value: 'chauffage',    label: 'Chauffage',         count: 3  },
  { value: 'installation', label: 'Installation',      count: 3  },
  { value: 'depannage',    label: 'Dépannage',         count: 1  },
]

const projects = [
  {
    id: 1, category: 'sdb',
    icon: '🚿', color1: '#1E3A5F', color2: '#2A6496',
    title: 'Salle de bain contemporaine',
    location: 'Marseille 8ème',
    desc: 'Rénovation complète avec douche italienne, meuble double vasque et carrelage grand format 120×60.',
    tags: ['Douche italienne', 'Meuble vasque', 'Carrelage'],
  },
  {
    id: 2, category: 'chauffage',
    icon: '🔥', color1: '#b45309', color2: '#d97706',
    title: 'Installation chaudière à condensation',
    location: 'Aix-en-Provence',
    desc: 'Remplacement chaudière ancienne génération par une chaudière à condensation Viessmann, économies 35%.',
    tags: ['Chaudière gaz', 'Condensation', 'Économie énergie'],
  },
  {
    id: 3, category: 'sdb',
    icon: '🛁', color1: '#7c3aed', color2: '#6d28d9',
    title: 'Salle de bain parentale de luxe',
    location: 'Cassis',
    desc: "Transformation d'une salle de bain en espace zen avec baignoire îlot, douche à pluie et chauffage au sol.",
    tags: ['Baignoire îlot', 'Chauffage au sol', 'Haut de gamme'],
  },
  {
    id: 4, category: 'installation',
    icon: '🚽', color1: '#0369a1', color2: '#0284c7',
    title: 'Installation WC suspendus',
    location: 'Toulon',
    desc: "Pose de 3 WC suspendus Geberit dans une maison en rénovation, avec bâtis d'encastrement.",
    tags: ['WC suspendu', 'Geberit', 'Rénovation'],
  },
  {
    id: 5, category: 'sdb',
    icon: '🪥', color1: '#059669', color2: '#047857',
    title: 'Salle d\'eau minimaliste',
    location: 'Aubagne',
    desc: 'Petite salle d\'eau optimisée pour un studio : douche, WC et lavabo dans 4m², effet "plus grand".',
    tags: ['Petit espace', 'Optimisation', 'Douche'],
  },
  {
    id: 6, category: 'chauffage',
    icon: '♨️', color1: '#dc2626', color2: '#b91c1c',
    title: 'Plancher chauffant 120m²',
    location: 'La Ciotat',
    desc: "Installation d'un plancher chauffant hydronique dans un appartement neuf en construction.",
    tags: ['Plancher chauffant', 'Hydronique', 'Construction neuve'],
  },
  {
    id: 7, category: 'installation',
    icon: '🔧', color1: '#475569', color2: '#334155',
    title: 'Réseau plomberie neuf',
    location: 'Marseille 13ème',
    desc: 'Création complète du réseau de plomberie d\'une maison : alimentation en cuivre, évacuations PVC.',
    tags: ['Cuivre', 'PVC', 'Construction'],
  },
  {
    id: 8, category: 'sdb',
    icon: '🏠', color1: '#1E3A5F', color2: '#162D4A',
    title: 'Rénovation salle de bain familiale',
    location: 'Salon-de-Provence',
    desc: 'Grande salle de bain 12m² entièrement rénovée pour une famille : 2 lavabos, douche et baignoire.',
    tags: ['Grande salle de bain', 'Famille', 'Complet'],
  },
  {
    id: 9, category: 'chauffage',
    icon: '❄️', color1: '#0284c7', color2: '#0369a1',
    title: 'Pompe à chaleur air/eau',
    location: 'Aix-en-Provence',
    desc: "Installation d'une PAC air/eau Daikin en remplacement d'une chaudière fioul, avec aide MaPrimeRénov'.",
    tags: ['PAC air/eau', 'Daikin', 'MaPrimeRénov'],
  },
  {
    id: 10, category: 'installation',
    icon: '💧', color1: '#0891b2', color2: '#0e7490',
    title: 'Adoucisseur d\'eau + filtration',
    location: 'Toulon',
    desc: 'Installation d\'un adoucisseur d\'eau Fleck et d\'un système de filtration sur l\'eau potable.',
    tags: ['Adoucisseur', 'Filtration', 'Qualité eau'],
  },
  {
    id: 11, category: 'sdb',
    icon: '✨', color1: '#9333ea', color2: '#7e22ce',
    title: 'Salle de bain accessible PMR',
    location: 'Marseille 6ème',
    desc: 'Aménagement d\'une salle de bain adaptée PMR avec douche à l\'italienne de plein pied et barres d\'appui.',
    tags: ['PMR', 'Accessibilité', 'Douche de plain-pied'],
  },
  {
    id: 12, category: 'depannage',
    icon: '🚨', color1: '#ea580c', color2: '#c2410c',
    title: 'Détection et réparation fuite enterrée',
    location: 'Marseille 9ème',
    desc: 'Localisation précise par corrélation acoustique d\'une fuite sur canalisation enterrée, réparation en 4h.',
    tags: ['Fuite enterrée', 'Corrélation acoustique', 'Urgence'],
  },
]

const filteredProjects = computed(() =>
  activeCategory.value === 'all'
    ? projects
    : projects.filter(p => p.category === activeCategory.value)
)

const projectStats = [
  { value: '2500+', label: 'Projets réalisés' },
  { value: '40+',   label: "Années d'expérience" },
  { value: '98%',   label: 'Clients satisfaits' },
  { value: '50+',   label: 'Communes couvertes' },
]
</script>

<style scoped>
.fade-enter-active,
.fade-leave-active { transition: opacity 0.3s, transform 0.3s; }
.fade-enter-from,
.fade-leave-to     { opacity: 0; transform: scale(0.95); }
</style>
