<template>
  <div>
    <!-- Page Header -->
    <div class="page-header relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-br from-navy via-navy-700 to-navy-900"></div>
      <div class="absolute inset-0 opacity-[0.04]"
        style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 40px 40px;">
      </div>
      <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-orange-400 font-semibold text-xs uppercase tracking-widest mb-3">Ce que nous proposons</div>
        <h1 class="text-4xl md:text-5xl font-extrabold mb-4">Nos Services</h1>
        <p class="text-blue-200 text-lg max-w-xl mx-auto">
          Des prestations complètes pour tous vos besoins en plomberie, chauffage et sanitaire.
        </p>
        <nav class="flex justify-center gap-2 mt-6 text-sm" aria-label="Breadcrumb">
          <RouterLink to="/" class="text-blue-300 hover:text-white transition-colors">Accueil</RouterLink>
          <span class="text-blue-400">/</span>
          <span class="text-white font-medium">Services</span>
        </nav>
      </div>
    </div>

    <!-- Services Detail -->
    <section class="py-20 bg-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-24">

        <div
          v-for="(service, idx) in services"
          :key="service.title"
          :class="['grid lg:grid-cols-2 gap-12 lg:gap-16 items-center', idx % 2 === 1 ? 'lg:grid-flow-col-dense' : '']"
        >
          <!-- Visual -->
          <div :class="idx % 2 === 1 ? 'lg:col-start-2' : ''">
            <div
              class="rounded-2xl aspect-video flex items-center justify-center text-white relative overflow-hidden"
              :style="{ background: `linear-gradient(135deg, ${service.color1}, ${service.color2})` }"
            >
              <div class="absolute inset-0 opacity-10"
                style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 30px 30px;">
              </div>
              <div class="text-center relative z-10">
                <div class="text-7xl mb-3">{{ service.icon }}</div>
                <div class="text-xl font-bold">{{ service.title }}</div>
              </div>
              <!-- Badge price range -->
              <div class="absolute bottom-4 right-4 bg-white/20 backdrop-blur-sm px-4 py-2 rounded-xl text-white text-sm font-semibold">
                À partir de {{ service.priceFrom }}
              </div>
            </div>
          </div>

          <!-- Content -->
          <div :class="idx % 2 === 1 ? 'lg:col-start-1' : ''">
            <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-2">{{ service.category }}</div>
            <h2 class="text-3xl font-extrabold text-navy mb-4">{{ service.title }}</h2>
            <p class="text-gray-500 leading-relaxed mb-6">{{ service.description }}</p>

            <ul class="space-y-2.5 mb-8">
              <li v-for="item in service.includes" :key="item" class="flex items-start gap-3">
                <div class="w-5 h-5 rounded-full bg-green-100 flex items-center justify-center flex-shrink-0 mt-0.5">
                  <svg class="w-3 h-3 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="3">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
                  </svg>
                </div>
                <span class="text-gray-700 text-sm">{{ item }}</span>
              </li>
            </ul>

            <RouterLink to="/contact" class="btn-primary">
              Demander un devis
            </RouterLink>
          </div>
        </div>
      </div>
    </section>

    <!-- Emergency CTA -->
    <section class="py-16 bg-navy">
      <div class="max-w-3xl mx-auto px-4 text-center text-white">
        <div class="w-16 h-16 rounded-2xl bg-orange-500 flex items-center justify-center mx-auto mb-5 text-3xl">🚨</div>
        <h2 class="text-3xl font-extrabold mb-4">Urgence plomberie ?</h2>
        <p class="text-blue-200 text-lg mb-8">
          Notre équipe est disponible 24h/24 et 7j/7 pour toute urgence. Intervention garantie en moins de 2 heures.
        </p>
        <a href="tel:+33491101010"
          class="inline-flex items-center gap-3 bg-orange-500 hover:bg-orange-600 text-white font-bold text-xl px-10 py-5 rounded-2xl transition-colors shadow-xl">
          <svg class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
            <path stroke-linecap="round" stroke-linejoin="round"
              d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
          </svg>
          04 91 10 10 10
        </a>
      </div>
    </section>

    <!-- FAQ -->
    <section class="py-20 bg-gray-50">
      <div class="max-w-3xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-12">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Questions fréquentes</div>
          <h2 class="text-3xl font-extrabold text-navy">Vos questions, nos réponses</h2>
        </div>
        <div class="space-y-3">
          <div
            v-for="faq in faqs"
            :key="faq.q"
            class="bg-white rounded-xl border border-gray-100 overflow-hidden"
          >
            <button
              @click="faq.open = !faq.open"
              class="w-full flex items-center justify-between px-6 py-5 text-left font-semibold text-navy hover:text-orange-500 transition-colors"
            >
              <span>{{ faq.q }}</span>
              <svg
                :class="['w-5 h-5 text-orange-500 transition-transform flex-shrink-0 ml-4', faq.open ? 'rotate-180' : '']"
                fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2.5"
              >
                <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
              </svg>
            </button>
            <div v-if="faq.open" class="px-6 pb-5 text-gray-500 text-sm leading-relaxed border-t border-gray-100 pt-4">
              {{ faq.a }}
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { reactive } from 'vue'

const services = [
  {
    category: 'Urgence',
    icon: '🚨',
    title: "Dépannage d'urgence 24h/7j",
    description: "Une fuite d'eau, un WC bouché, un dégât des eaux ? Notre équipe d'intervention rapide se déplace chez vous en moins de 2 heures, 7 jours sur 7, y compris les jours fériés. Nous résolvons le problème et sécurisons votre logement.",
    includes: [
      "Intervention en moins de 2h, 24h/24 et 7j/7",
      "Diagnostic complet de l'installation",
      "Réparation fuite, débouchage, dégât des eaux",
      "Arrêt d'urgence et mise en sécurité",
      "Devis sur place avant toute intervention payante",
    ],
    priceFrom: '89 €',
    color1: '#1E3A5F',
    color2: '#2A4F82',
  },
  {
    category: 'Sanitaire',
    icon: '🛁',
    title: 'Installation Sanitaire Complète',
    description: "Nous réalisons l'installation complète de tous vos équipements sanitaires : douche, baignoire, lavabo, WC suspendu ou au sol, bidet. Nos plombiers maîtrisent toutes les marques et tous les styles, du classique au contemporain.",
    includes: [
      "Pose de WC, douche, baignoire, lavabo",
      "Installation robinetterie et mitigeurs",
      "Raccordement eau froide/chaude et évacuation",
      "Pose de meuble vasque et sèche-serviettes",
      "Garantie pièces et main d'œuvre 2 ans",
    ],
    priceFrom: '150 €',
    color1: '#0369a1',
    color2: '#0284c7',
  },
  {
    category: 'Rénovation',
    icon: '🏠',
    title: 'Rénovation Salle de Bain',
    description: "Transformez votre salle de bain en un espace moderne et fonctionnel. Nous prenons en charge l'intégralité des travaux : démolition, plomberie, carrelage, faïence, électricité et équipements. Un interlocuteur unique pour votre chantier.",
    includes: [
      "Conception et plan 3D de votre salle de bain",
      "Démolition et évacuation des gravats",
      "Pose carrelage, faïence et joints",
      "Douche italienne et paroi de douche",
      "Meuble vasque double vasque et miroir",
      "Délai respecté et chantier propre",
    ],
    priceFrom: '2 500 €',
    color1: '#7c3aed',
    color2: '#6d28d9',
  },
  {
    category: 'Énergie',
    icon: '🔥',
    title: 'Chauffage & Chaudière',
    description: "Installation, remplacement et entretien de toutes vos installations de chauffage. Nous sommes spécialisés dans les chaudières à condensation, pompes à chaleur et systèmes de chauffage central. Réductions d'impôts et aides disponibles.",
    includes: [
      "Installation chaudière gaz, fioul, pompe à chaleur",
      "Remplacement chaudière ancienne génération",
      "Entretien annuel et mise en conformité",
      "Rééquilibrage radiateurs et purge",
      "Conseils aides financières (MaPrimeRénov')",
    ],
    priceFrom: '1 200 €',
    color1: '#dc2626',
    color2: '#b91c1c',
  },
  {
    category: 'Diagnostic',
    icon: '🔍',
    title: 'Détection de Fuites',
    description: "Grâce à nos équipements de pointe (caméra endoscopique, thermographie infrarouge, corrélation acoustique), nous localisons précisément les fuites cachées dans vos murs, planchers et canalisations, sans destruction inutile.",
    includes: [
      "Caméra endoscopique dans les canalisations",
      "Thermographie infrarouge sans travaux",
      "Corrélation acoustique pour fuites enterrées",
      "Rapport de diagnostic détaillé",
      "Réparation ciblée limitant la casse",
    ],
    priceFrom: '180 €',
    color1: '#059669',
    color2: '#047857',
  },
  {
    category: 'Maintenance',
    icon: '🔩',
    title: 'Entretien & Maintenance',
    description: "Prévenez les pannes et prolongez la durée de vie de vos installations grâce à nos contrats d'entretien. Un technicien dédié visite votre logement chaque année pour contrôler et optimiser tous vos équipements.",
    includes: [
      "Contrat annuel avec visite planifiée",
      "Vérification de toute l'installation",
      "Détartrage et purge des circuits",
      "Rapport d'intervention écrit",
      "Priorité d'intervention en cas de panne",
    ],
    priceFrom: '99 €/an',
    color1: '#d97706',
    color2: '#b45309',
  },
]

const faqs = reactive([
  {
    open: false,
    q: "Quel est votre délai d'intervention en urgence ?",
    a: "En cas d'urgence, nous intervenons en moins de 2 heures dans notre zone d'intervention principale (Marseille, Aix-en-Provence, Toulon et environs). Pour les urgences nocturnes et week-ends, le délai peut aller jusqu'à 3 heures.",
  },
  {
    open: false,
    q: "Proposez-vous des devis gratuits ?",
    a: "Oui, tous nos devis sont gratuits et sans engagement. Vous pouvez nous contacter par téléphone, via le formulaire en ligne, ou demander une visite sur site pour les projets de rénovation importants.",
  },
  {
    open: false,
    q: "Êtes-vous couverts par une assurance ?",
    a: "Oui, nous disposons d'une assurance responsabilité civile professionnelle et d'une garantie décennale pour tous nos travaux. Nos artisans sont certifiés RGE (Reconnu Garant de l'Environnement).",
  },
  {
    open: false,
    q: "Dans quelles zones géographiques intervenez-vous ?",
    a: "Nous intervenons dans tout le Sud PACA : Marseille, Aix-en-Provence, Toulon, Aubagne, La Ciotat, Cassis, Salon-de-Provence et les communes alentours dans un rayon de 60 km.",
  },
  {
    open: false,
    q: "Quels modes de paiement acceptez-vous ?",
    a: "Nous acceptons les règlements par virement bancaire, chèque et carte bancaire (via terminal mobile). Pour les chantiers importants, un échelonnement en 2 ou 3 fois peut être proposé.",
  },
])
</script>
