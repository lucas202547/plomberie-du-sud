<template>
  <div>
    <!-- Page Header -->
    <div class="page-header relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-br from-navy via-navy-700 to-navy-900"></div>
      <div class="absolute inset-0 opacity-[0.04]"
        style="background-image: radial-gradient(circle, white 1px, transparent 1px); background-size: 40px 40px;">
      </div>
      <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-orange-400 font-semibold text-xs uppercase tracking-widest mb-3">Parlons de votre projet</div>
        <h1 class="text-4xl md:text-5xl font-extrabold mb-4">Contact & Devis Gratuit</h1>
        <p class="text-blue-200 text-lg max-w-xl mx-auto">
          Réponse garantie sous 24h. Pour une urgence, appelez directement le <strong>04 91 10 10 10</strong>.
        </p>
        <nav class="flex justify-center gap-2 mt-6 text-sm" aria-label="Breadcrumb">
          <RouterLink to="/" class="text-blue-300 hover:text-white transition-colors">Accueil</RouterLink>
          <span class="text-blue-400">/</span>
          <span class="text-white font-medium">Contact</span>
        </nav>
      </div>
    </div>

    <section class="py-16 bg-gray-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid lg:grid-cols-3 gap-10">

          <!-- ===== FORM ===== -->
          <div class="lg:col-span-2">
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8">

              <!-- Success -->
              <div v-if="submitStatus === 'success'" class="text-center py-12">
                <div class="w-20 h-20 rounded-full bg-green-100 flex items-center justify-center mx-auto mb-5">
                  <svg class="w-10 h-10 text-green-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
                  </svg>
                </div>
                <h2 class="text-2xl font-extrabold text-navy mb-3">Demande envoyée !</h2>
                <p class="text-gray-500 max-w-sm mx-auto mb-6">
                  Merci <strong>{{ form.prenom }}</strong> ! Nous vous recontacterons dans les 24h pour votre devis.
                </p>
                <button @click="resetForm" class="btn-primary">
                  Nouvelle demande
                </button>
              </div>

              <!-- Error -->
              <div v-else-if="submitStatus === 'error'"
                class="mb-6 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-xl flex items-start gap-3">
                <svg class="w-5 h-5 flex-shrink-0 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v2m0 4h.01M10.29 3.86L1.82 18a2 2 0 001.71 3h16.94a2 2 0 001.71-3L13.71 3.86a2 2 0 00-3.42 0z" />
                </svg>
                <div>
                  <div class="font-semibold">Une erreur s'est produite</div>
                  <div class="text-sm mt-0.5">{{ errorMessage }}</div>
                </div>
              </div>

              <!-- Form -->
              <form v-if="submitStatus !== 'success'" @submit.prevent="submitForm" class="space-y-6">
                <div>
                  <h2 class="text-xl font-extrabold text-navy mb-1">Demande de devis gratuit</h2>
                  <p class="text-gray-400 text-sm">Tous les champs marqués * sont obligatoires.</p>
                </div>

                <!-- Urgency toggle -->
                <div class="flex items-center justify-between bg-orange-50 border border-orange-200 rounded-xl px-5 py-4">
                  <div>
                    <div class="font-semibold text-orange-700">C'est une urgence</div>
                    <div class="text-orange-600 text-xs mt-0.5">Intervention en moins de 2h — appelez le <strong>04 91 10 10 10</strong></div>
                  </div>
                  <label class="relative inline-flex items-center cursor-pointer">
                    <input v-model="form.urgence" type="checkbox" class="sr-only peer" />
                    <div class="w-11 h-6 bg-gray-200 peer-checked:bg-orange-500 rounded-full transition-colors
                      after:content-[''] after:absolute after:top-0.5 after:left-0.5 after:bg-white after:rounded-full after:w-5 after:h-5 after:transition-transform peer-checked:after:translate-x-5">
                    </div>
                  </label>
                </div>

                <!-- Name row -->
                <div class="grid sm:grid-cols-2 gap-4">
                  <div>
                    <label class="label">Prénom *</label>
                    <input v-model="form.prenom" type="text" class="input-field" placeholder="Jean" required />
                  </div>
                  <div>
                    <label class="label">Nom *</label>
                    <input v-model="form.nom" type="text" class="input-field" placeholder="Dupont" required />
                  </div>
                </div>

                <!-- Contact row -->
                <div class="grid sm:grid-cols-2 gap-4">
                  <div>
                    <label class="label">Email *</label>
                    <input v-model="form.email" type="email" class="input-field" placeholder="jean@exemple.fr" required />
                  </div>
                  <div>
                    <label class="label">Téléphone *</label>
                    <input v-model="form.telephone" type="tel" class="input-field" placeholder="04 91 10 10 10" required />
                  </div>
                </div>

                <!-- Service -->
                <div>
                  <label class="label">Type de service *</label>
                  <select v-model="form.type_service" class="input-field" required>
                    <option value="">— Sélectionnez un service —</option>
                    <option v-for="s in serviceOptions" :key="s" :value="s">{{ s }}</option>
                  </select>
                </div>

                <!-- Address -->
                <div class="grid sm:grid-cols-3 gap-4">
                  <div class="sm:col-span-2">
                    <label class="label">Adresse</label>
                    <input v-model="form.adresse" type="text" class="input-field" placeholder="12 rue des Lilas" />
                  </div>
                  <div>
                    <label class="label">Code postal</label>
                    <input v-model="form.code_postal" type="text" class="input-field" placeholder="13000" maxlength="5" />
                  </div>
                </div>

                <div>
                  <label class="label">Ville</label>
                  <input v-model="form.ville" type="text" class="input-field" placeholder="Marseille" />
                </div>

                <!-- Date -->
                <div>
                  <label class="label">Date d'intervention souhaitée</label>
                  <input v-model="form.date_souhaitee" type="date" class="input-field" :min="today" />
                </div>

                <!-- Description -->
                <div>
                  <label class="label">Description du problème ou du projet *</label>
                  <textarea
                    v-model="form.description"
                    rows="5"
                    class="input-field resize-none"
                    placeholder="Décrivez votre besoin en détail : symptômes observés, type d'installation, surface approximative..."
                    required
                  ></textarea>
                  <div class="text-xs text-gray-400 mt-1 text-right">{{ form.description.length }} / 1000 caractères</div>
                </div>

                <!-- RGPD -->
                <div class="flex items-start gap-3">
                  <input v-model="form.rgpd" type="checkbox" id="rgpd"
                    class="mt-1 w-4 h-4 rounded border-gray-300 text-orange-500 focus:ring-orange-500" required />
                  <label for="rgpd" class="text-sm text-gray-500">
                    J'accepte que mes données soient utilisées pour traiter ma demande de devis, conformément à notre
                    <a href="#" class="text-navy underline">politique de confidentialité</a>. *
                  </label>
                </div>

                <button type="submit" :disabled="isSubmitting" class="btn-primary w-full py-4 text-base">
                  <svg v-if="isSubmitting" class="animate-spin w-5 h-5" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8v8H4z"></path>
                  </svg>
                  <svg v-else class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" />
                  </svg>
                  {{ isSubmitting ? 'Envoi en cours...' : 'Envoyer ma demande de devis' }}
                </button>
              </form>
            </div>
          </div>

          <!-- ===== SIDEBAR ===== -->
          <div class="space-y-6">

            <!-- Emergency card -->
            <div class="bg-orange-500 rounded-2xl p-6 text-white">
              <div class="flex items-center gap-3 mb-3">
                <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center text-xl">🚨</div>
                <div class="font-bold text-lg">Urgence 24h/7j</div>
              </div>
              <p class="text-orange-100 text-sm mb-4">Fuite, canalisation bouchée, panne chaudière ? Appelez-nous directement.</p>
              <a href="tel:+33491101010"
                class="flex items-center justify-center gap-2 bg-white text-orange-600 font-bold py-3 rounded-xl hover:bg-orange-50 transition-colors">
                <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round"
                    d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
                </svg>
                04 91 10 10 10
              </a>
            </div>

            <!-- Contact details -->
            <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-6 space-y-4">
              <h3 class="font-bold text-navy text-lg">Nos coordonnées</h3>
              <div v-for="info in contactInfo" :key="info.label" class="flex items-start gap-3">
                <div class="w-9 h-9 rounded-xl bg-blue-50 flex items-center justify-center flex-shrink-0" v-html="info.icon"></div>
                <div>
                  <div class="text-xs text-gray-400 font-medium uppercase tracking-wide">{{ info.label }}</div>
                  <div class="text-gray-700 text-sm font-medium mt-0.5" v-html="info.value"></div>
                </div>
              </div>
            </div>

            <!-- Hours -->
            <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-6">
              <h3 class="font-bold text-navy text-lg mb-4">Horaires</h3>
              <div class="space-y-2 text-sm">
                <div v-for="slot in hours" :key="slot.day" class="flex justify-between items-center">
                  <span class="text-gray-600">{{ slot.day }}</span>
                  <span :class="['font-semibold', slot.special ? 'text-orange-500' : 'text-navy']">{{ slot.time }}</span>
                </div>
              </div>
            </div>

            <!-- Trust -->
            <div class="bg-navy rounded-2xl p-6 text-white">
              <h3 class="font-bold text-lg mb-4">Nos engagements</h3>
              <ul class="space-y-2.5 text-sm text-blue-200">
                <li v-for="commitment in commitments" :key="commitment" class="flex items-center gap-2">
                  <svg class="w-4 h-4 text-orange-400 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2.5">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
                  </svg>
                  {{ commitment }}
                </li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { supabase } from '@/lib/supabase.js'

const today = new Date().toISOString().split('T')[0]

const form = reactive({
  prenom: '', nom: '', email: '', telephone: '',
  type_service: '', adresse: '', code_postal: '', ville: '',
  date_souhaitee: '', description: '', urgence: false, rgpd: false,
})

const isSubmitting  = ref(false)
const submitStatus  = ref(null)  // null | 'success' | 'error'
const errorMessage  = ref('')

async function submitForm() {
  if (!form.rgpd) return

  isSubmitting.value = true
  submitStatus.value = null

  try {
    if (supabase) {
      const { error } = await supabase.from('devis').insert([{
        nom:            form.nom,
        prenom:         form.prenom,
        email:          form.email,
        telephone:      form.telephone,
        type_service:   form.type_service,
        description:    form.description,
        adresse:        form.adresse || null,
        code_postal:    form.code_postal || null,
        ville:          form.ville || null,
        date_souhaitee: form.date_souhaitee || null,
        urgence:        form.urgence,
      }])
      if (error) throw error
    } else {
      // Supabase not configured — simulate success for demo
      await new Promise(resolve => setTimeout(resolve, 800))
    }
    submitStatus.value = 'success'
  } catch (err) {
    submitStatus.value = 'error'
    errorMessage.value = err.message || 'Veuillez réessayer ou nous appeler directement.'
  } finally {
    isSubmitting.value = false
  }
}

function resetForm() {
  Object.assign(form, {
    prenom: '', nom: '', email: '', telephone: '',
    type_service: '', adresse: '', code_postal: '', ville: '',
    date_souhaitee: '', description: '', urgence: false, rgpd: false,
  })
  submitStatus.value = null
}

const serviceOptions = [
  "Dépannage d'urgence",
  "Installation sanitaire (WC, lavabo, douche…)",
  "Rénovation salle de bain",
  "Chauffage & chaudière",
  "Pompe à chaleur",
  "Détection de fuite",
  "Débouchage canalisation",
  "Entretien & maintenance",
  "Autre",
]

const contactInfo = [
  {
    label: 'Adresse',
    icon: `<svg class="w-4 h-4 text-navy" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/><path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/></svg>`,
    value: '12 Rue des Artisans<br>13000 Marseille',
  },
  {
    label: 'Téléphone',
    icon: `<svg class="w-4 h-4 text-navy" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"/></svg>`,
    value: '<a href="tel:+33491101010" class="hover:text-orange-500 transition-colors font-semibold">04 91 10 10 10</a>',
  },
  {
    label: 'Email',
    icon: `<svg class="w-4 h-4 text-navy" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/></svg>`,
    value: '<a href="mailto:contact@plomberie-du-sud.fr" class="hover:text-orange-500 transition-colors">contact@plomberie-du-sud.fr</a>',
  },
]

const hours = [
  { day: 'Lundi – Vendredi', time: '8h00 – 19h00' },
  { day: 'Samedi',           time: '8h00 – 17h00' },
  { day: 'Dimanche',         time: 'Urgences uniquement' },
  { day: 'Jours fériés',     time: 'Urgences uniquement', special: true },
]

const commitments = [
  'Devis gratuit & sans engagement',
  'Réponse sous 24h ouvrées',
  'Transparence totale des tarifs',
  'Artisans certifiés et assurés',
  'Satisfaction garantie',
]
</script>
