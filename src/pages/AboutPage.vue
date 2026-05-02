<template>
  <div>
    <!-- Page Header -->
    <div class="page-header relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-br from-navy via-navy-700 to-navy-900"></div>
      <div class="absolute inset-0 opacity-[0.04]"
        style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 40px 40px;">
      </div>
      <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-orange-400 font-semibold text-xs uppercase tracking-widest mb-3">Notre histoire</div>
        <h1 class="text-4xl md:text-5xl font-extrabold mb-4">À Propos de Nous</h1>
        <p class="text-blue-200 text-lg max-w-xl mx-auto">
          Une entreprise familiale passionnée, au service des habitants de la région PACA depuis 1982.
        </p>
        <nav class="flex justify-center gap-2 mt-6 text-sm" aria-label="Breadcrumb">
          <RouterLink to="/" class="text-blue-300 hover:text-white transition-colors">Accueil</RouterLink>
          <span class="text-blue-400">/</span>
          <span class="text-white font-medium">À propos</span>
        </nav>
      </div>
    </div>

    <!-- Story Section -->
    <section class="py-20 bg-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid lg:grid-cols-2 gap-16 items-center">
          <!-- Visual -->
          <div class="relative">
            <div class="bg-gradient-to-br from-navy to-navy-700 rounded-2xl aspect-[4/3] flex flex-col items-center justify-center text-white relative overflow-hidden">
              <div class="absolute -top-16 -right-16 w-56 h-56 bg-orange-500/10 rounded-full"></div>
              <div class="absolute -bottom-16 -left-16 w-56 h-56 bg-orange-500/10 rounded-full"></div>
              <div class="text-8xl mb-4">👨‍🔧</div>
              <div class="text-xl font-bold">Maxime PLOMBOS</div>
              <div class="text-blue-300 text-sm mt-1">Fondateur & Gérant</div>
            </div>
            <!-- Founded badge -->
            <div class="absolute -top-5 -right-5 bg-orange-500 text-white rounded-2xl p-4 shadow-xl text-center">
              <div class="text-2xl font-extrabold">1982</div>
              <div class="text-xs font-medium">Fondée en</div>
            </div>
          </div>

          <!-- Content -->
          <div>
            <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Notre histoire</div>
            <h2 class="text-3xl md:text-4xl font-extrabold text-navy mb-6">
              40+ ans de passion pour la plomberie
            </h2>
            <div class="space-y-4 text-gray-500 leading-relaxed">
              <p>
                Plomberie du Sud a été fondée en 1982 par Maxime PLOMBOS, plombier de formation avec une expertise reconnue dans les plus grandes entreprises du secteur. Sa vision : créer une entreprise humaine, réactive et de qualité, ancrée dans les valeurs du Sud.
              </p>
              <p>
                En plus de quarante ans, l'entreprise a grandi pour réunir une équipe de 8 techniciens qualifiés, spécialisés dans la plomberie résidentielle, la rénovation de salles de bain et l'installation de systèmes de chauffage modernes.
              </p>
              <p>
                Aujourd'hui, Plomberie du Sud intervient dans toute la région PACA (Provence-Alpes-Côte d'Azur), avec plus de 2 500 chantiers réalisés et un taux de satisfaction de 98%. Notre succès repose sur une chose simple : nous traitons chaque client comme nous aimerions être traités.
              </p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Timeline -->
    <section class="py-20 bg-gray-50">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-14">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Nos étapes clés</div>
          <h2 class="text-3xl font-extrabold text-navy">Notre parcours</h2>
        </div>
        <div class="relative">
          <div class="absolute left-6 md:left-1/2 md:-translate-x-px top-0 bottom-0 w-0.5 bg-gray-200"></div>
          <div class="space-y-10">
            <div
              v-for="(milestone, idx) in milestones"
              :key="milestone.year"
              :class="['relative flex gap-6', idx % 2 === 0 ? 'md:flex-row' : 'md:flex-row-reverse', 'md:gap-10']"
            >
              <!-- Dot -->
              <div class="absolute left-6 md:left-1/2 w-4 h-4 rounded-full bg-orange-500 border-4 border-white shadow-md -translate-x-1.5 md:-translate-x-2 top-3 z-10"></div>
              <!-- Card (shifted for proper alignment) -->
              <div :class="['ml-14 md:ml-0 md:w-[calc(50%-2.5rem)]', idx % 2 === 0 ? 'md:text-right' : '']">
                <div class="bg-white rounded-xl p-5 border border-gray-100 shadow-sm">
                  <div class="text-orange-500 font-extrabold text-lg">{{ milestone.year }}</div>
                  <div class="font-bold text-navy mt-0.5">{{ milestone.title }}</div>
                  <div class="text-gray-500 text-sm mt-1">{{ milestone.desc }}</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Values -->
    <section class="py-20 bg-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-14">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Ce qui nous guide</div>
          <h2 class="text-3xl md:text-4xl font-extrabold text-navy">Nos valeurs</h2>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
          <div v-for="value in values" :key="value.title" class="text-center p-6">
            <div class="w-16 h-16 rounded-2xl bg-blue-50 flex items-center justify-center mx-auto mb-4 text-3xl">
              {{ value.icon }}
            </div>
            <h3 class="font-bold text-navy text-lg mb-2">{{ value.title }}</h3>
            <p class="text-gray-500 text-sm leading-relaxed">{{ value.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Team -->
    <section class="py-20 bg-gray-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-14">
          <div class="text-orange-500 font-semibold text-xs uppercase tracking-widest mb-3">Les visages de Plomberie du Sud</div>
          <h2 class="text-3xl md:text-4xl font-extrabold text-navy">Notre équipe</h2>
          <p class="mt-4 text-gray-500 max-w-lg mx-auto">
            Des techniciens passionnés, certifiés et formés régulièrement aux nouvelles technologies.
          </p>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
          <div v-for="member in team" :key="member.name"
            class="bg-white rounded-2xl overflow-hidden border border-gray-100 shadow-sm hover:shadow-md transition-all">
            <div
              class="h-40 flex items-center justify-center text-6xl"
              :style="{ background: `linear-gradient(135deg, ${member.color1}, ${member.color2})` }"
            >
              {{ member.avatar }}
            </div>
            <div class="p-5">
              <div class="font-bold text-navy">{{ member.name }}</div>
              <div class="text-orange-500 text-sm font-medium">{{ member.role }}</div>
              <div class="text-gray-500 text-xs mt-2">{{ member.desc }}</div>
              <div class="flex flex-wrap gap-1 mt-3">
                <span v-for="skill in member.skills" :key="skill"
                  class="px-2 py-0.5 bg-blue-50 text-navy text-xs rounded-full font-medium">{{ skill }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Certifications -->
    <section class="py-16 bg-navy text-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-10">
          <div class="text-orange-400 font-semibold text-xs uppercase tracking-widest mb-3">Reconnus et certifiés</div>
          <h2 class="text-3xl font-extrabold">Nos certifications & garanties</h2>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
          <div v-for="cert in certifications" :key="cert.label"
            class="bg-white/10 border border-white/15 rounded-2xl p-5 text-center hover:bg-white/15 transition-colors">
            <div class="text-4xl mb-3">{{ cert.icon }}</div>
            <div class="font-bold">{{ cert.label }}</div>
            <div class="text-blue-300 text-xs mt-1">{{ cert.desc }}</div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
const milestones = [
  { year: '1982', title: 'Création de l\'entreprise', desc: 'Maxime PLOMBOS fonde Plomberie du Sud à Marseille avec 2 techniciens.' },
  { year: '1990', title: 'Extension de la zone', desc: 'Ouverture vers Aix-en-Provence et Toulon, recrutement de 3 techniciens supplémentaires.' },
  { year: '2000', title: 'Certification RGE', desc: 'Obtention de la certification RGE, permettant à nos clients de bénéficier d\'aides fiscales.' },
  { year: '2008', title: '1000ème chantier', desc: 'Étape symbolique franchie. Lancement du service de maintenance annuel.' },
  { year: '2016', title: 'Modernisation des outils', desc: 'Acquisition de matériel de détection haute technologie (caméra thermique, endoscopie).' },
  { year: '2024', title: '40+ ans d\'excellence', desc: 'Plus de 40 ans d\'expertise avec 2500+ chantiers et une équipe de 8 techniciens qualifiés.' },
]

const values = [
  { icon: '🤝', title: 'Confiance',    desc: 'Nous établissons une relation de confiance durable avec chaque client, basée sur la transparence et l\'honnêteté.' },
  { icon: '⚡', title: 'Réactivité',   desc: 'Disponibles 24h/7j, nous intervenons vite car une urgence ne peut pas attendre.' },
  { icon: '🏆', title: 'Excellence',   desc: 'Nous utilisons des matériaux de qualité professionnelle et travaillons dans les règles de l\'art.' },
  { icon: '🌿', title: 'Durabilité',   desc: 'Nous conseillons des solutions éco-responsables pour réduire votre impact environnemental.' },
]

const team = [
  {
    name: 'Maxime PLOMBOS', role: 'Fondateur & Gérant',
    avatar: '👨‍🔧', color1: '#1E3A5F', color2: '#2A4F82',
    desc: '40+ ans d\'expérience, spécialiste en installation et rénovation.',
    skills: ['Gestion', 'Installation', 'Conseil'],
  },
  {
    name: 'Sophie Laurent', role: 'Responsable Chantiers',
    avatar: '👩‍🔧', color1: '#7c3aed', color2: '#6d28d9',
    desc: 'Coordinatrice de projets, spécialisée en rénovation de salles de bain.',
    skills: ['Rénovation', 'Carrelage', 'Coordination'],
  },
  {
    name: 'Antoine Dubois', role: 'Technicien Senior',
    avatar: '👨‍🏭', color1: '#0369a1', color2: '#0284c7',
    desc: 'Expert en chauffage et pompes à chaleur, certifié PAC et RGE.',
    skills: ['Chauffage', 'PAC', 'Diagnostic'],
  },
  {
    name: 'Marie Fabre', role: 'Service Client',
    avatar: '👩‍💼', color1: '#059669', color2: '#047857',
    desc: 'Votre interlocutrice pour devis, planification et suivi de chantier.',
    skills: ['Devis', 'Planning', 'SAV'],
  },
]

const certifications = [
  { icon: '🏅', label: 'Certifié RGE',       desc: 'Reconnu Garant de l\'Environnement' },
  { icon: '🛡️', label: 'Garantie Décennale', desc: 'Tous nos travaux garantis 10 ans' },
  { icon: '✅', label: 'RC Professionnelle',  desc: 'Assurance complète' },
  { icon: '🔧', label: 'Qualibat',            desc: 'Qualification artisanale' },
]
</script>
