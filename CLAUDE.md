# CLAUDE.md — Plomberie du Sud

Documentation de référence pour le projet. À lire avant toute intervention sur le code.

---

## Informations de l'entreprise

| Champ | Valeur |
|---|---|
| Nom | Plomberie du Sud |
| Gérant / Fondateur | Maxime PLOMBOS |
| Téléphone | 04 91 10 10 10 |
| Lien tel: | `tel:+33491101010` |
| Année de création | 1982 |
| Zone d'intervention | Région PACA (Provence-Alpes-Côte d'Azur) |
| Villes couvertes | Marseille, Aix-en-Provence, Toulon, Aubagne, La Ciotat, Cassis, Salon-de-Provence — rayon 60 km |
| Email | contact@plomberie-du-sud.fr |
| Adresse | 12 Rue des Artisans, 13000 Marseille |

---

## Stack technique

| Outil | Version | Rôle |
|---|---|---|
| Vue.js | ^3.4 | Framework UI (Composition API, `<script setup>`) |
| Vue Router | ^4.3 | Routing SPA (history mode) |
| Vite | ^5.2 | Bundler / dev server |
| Tailwind CSS | ^3.4 | Styles utilitaires |
| PostCSS + Autoprefixer | ^8.4 / ^10.4 | Traitement CSS |
| Supabase JS | ^2.39 | Backend-as-a-service (base de données + auth) |
| Inter (Google Fonts) | — | Police principale |

Commandes principales :
```bash
cd plomberie-du-sud
npm install       # installer les dépendances
npm run dev       # serveur de développement (localhost:5173)
npm run build     # build de production → dist/
npm run preview   # prévisualiser le build
```

---

## Structure des fichiers

```
deuxième_site_internet CC/
├── CLAUDE.md                        ← ce fichier
├── .env                             ← credentials Supabase (ne pas committer)
├── plomberie-du-sud/
│   ├── index.html                   ← point d'entrée HTML, balises meta/og
│   ├── package.json
│   ├── vite.config.js               ← alias @ → src/
│   ├── tailwind.config.js           ← couleurs custom (navy), polices, animations
│   ├── postcss.config.js
│   ├── vercel.json                  ← config déploiement Vercel (rewrites SPA)
│   ├── .env.example                 ← template variables d'environnement
│   ├── .gitignore
│   ├── public/
│   │   └── favicon.svg
│   ├── src/
│   │   ├── main.js                  ← bootstrap Vue + router
│   │   ├── App.vue                  ← layout racine (Navbar + RouterView + Footer)
│   │   ├── assets/
│   │   │   └── main.css             ← styles globaux Tailwind + classes utilitaires custom
│   │   ├── components/layout/
│   │   │   ├── Navbar.vue           ← navigation fixe, transparente → blanche au scroll
│   │   │   └── Footer.vue           ← bande urgence orange + pied de page 4 colonnes
│   │   ├── lib/
│   │   │   └── supabase.js          ← client Supabase (null si .env absent → mode démo)
│   │   ├── pages/
│   │   │   ├── HomePage.vue         ← /
│   │   │   ├── ServicesPage.vue     ← /services
│   │   │   ├── RealisationsPage.vue ← /realisations
│   │   │   ├── AboutPage.vue        ← /a-propos
│   │   │   └── ContactPage.vue      ← /contact
│   │   └── router/
│   │       └── index.js             ← routes + scroll behavior + title guard
│   └── supabase/
│       └── schema.sql               ← DDL table devis + RLS policies
```

---

## Pages et leur rôle

### `/` — HomePage.vue
Section hero avec CTA téléphone + devis, bande de confiance (badges), aperçu 6 services, stats (40+ ans, 2500+ chantiers, 98% satisfaction), teaser "À propos", témoignages clients, bannière CTA orange.

### `/services` — ServicesPage.vue
Détail des 6 prestations en alternance texte/visuel (urgence, sanitaire, rénovation SDB, chauffage, détection fuites, maintenance), CTA urgence centré avec numéro, FAQ accordéon (5 questions).

### `/realisations` — RealisationsPage.vue
Grille filtrée de 12 projets (filtres : sdb, chauffage, installation, dépannage), stats du portfolio, CTA devis. Animations TransitionGroup sur le filtre.

### `/a-propos` — AboutPage.vue
Histoire de l'entreprise, timeline des étapes clés (1982 → 2024), valeurs (4 cartes), équipe (4 membres dont Maxime PLOMBOS gérant), certifications (RGE, décennale, RC Pro, Qualibat).

### `/contact` — ContactPage.vue
Formulaire devis (prénom, nom, email, téléphone, type de service, adresse, date souhaitée, description, case RGPD), toggle urgence, soumission vers Supabase table `devis`, sidebar avec carte urgence, coordonnées, horaires, engagements. En mode démo (sans Supabase), simule un succès après 800 ms.

---

## Design — Couleurs

| Nom | Hex | Usage |
|---|---|---|
| `navy` (DEFAULT) | `#1E3A5F` | Couleur principale — textes, fonds sombres, navbar scrollée |
| `navy-700` | `#162C4C` | Fonds dégradés |
| `navy-900` | `#0E1E39` | Dégradés profonds |
| Orange 500 | `#F97316` (Tailwind) | Accents, boutons primaires, bande urgence |
| Orange 400 | `#FB923C` | Textes accentués sur fond sombre |
| Orange 300 | `#FCD34D` | Logo navbar fond transparent |
| Blue 200 | `#BFDBFE` | Textes secondaires sur fond navy |
| White | `#FFFFFF` | Fonds de cartes, textes sur fond coloré |
| Gray 50 | `#F9FAFB` | Fonds de sections alternées |

Classes utilitaires définies dans `main.css` :
- `.btn-primary` — bouton orange plein
- `.btn-secondary` — bouton navy plein
- `.btn-outline-white` — bouton contour blanc (hero)
- `.input-field` — champ de formulaire stylisé
- `.label` — label de formulaire
- `.page-header` — en-tête de page intérieure (fond navy, padding, texte centré)

Police : **Inter** (weights 400 → 900), chargée via Google Fonts.

---

## Configuration Supabase

### Variables d'environnement (fichier `.env`)
```
VITE_SUPABASE_URL=https://tgqstpwjoklmzqeezjjp.supabase.co/
VITE_SUPABASE_ANON_KEY=<voir .env>
```

> La clé anon est publique par design (Row Level Security activée). Ne jamais exposer la `service_role` key.

### Table : `devis`

| Colonne | Type | Contrainte | Description |
|---|---|---|---|
| `id` | UUID | PK, DEFAULT gen_random_uuid() | Identifiant unique |
| `nom` | VARCHAR(100) | NOT NULL | Nom du client |
| `prenom` | VARCHAR(100) | NOT NULL | Prénom du client |
| `email` | VARCHAR(255) | NOT NULL | Email de contact |
| `telephone` | VARCHAR(20) | NOT NULL | Téléphone |
| `type_service` | VARCHAR(100) | — | Service demandé |
| `description` | TEXT | — | Description du besoin |
| `adresse` | VARCHAR(255) | — | Adresse du chantier |
| `code_postal` | VARCHAR(10) | — | Code postal |
| `ville` | VARCHAR(100) | — | Ville |
| `date_souhaitee` | DATE | — | Date d'intervention souhaitée |
| `urgence` | BOOLEAN | DEFAULT FALSE | Demande urgente |
| `statut` | VARCHAR(50) | DEFAULT 'nouveau' | `nouveau` / `en_cours` / `traite` |
| `created_at` | TIMESTAMPTZ | DEFAULT NOW() | Horodatage de création |

### Politiques RLS

| Politique | Rôle | Opération |
|---|---|---|
| `Insertions publiques` | `anon` | INSERT uniquement (formulaire de contact) |
| `Lecture admin` | `authenticated` | SELECT (espace admin) |
| `Mise à jour admin` | `authenticated` | UPDATE (changer le statut) |

### Index
- `devis_created_at_idx` — tri par date décroissante
- `devis_statut_idx` — filtrage par statut

### Initialisation
```sql
-- À exécuter une seule fois dans l'éditeur SQL Supabase
-- Fichier : plomberie-du-sud/supabase/schema.sql
```

---

## Comportements importants

- **Mode démo** : si `.env` est absent ou incomplet, `supabase.js` exporte `null`. Le formulaire de contact simule alors un succès sans erreur (timeout 800 ms). Aucune donnée n'est enregistrée.
- **Routing SPA** : `vercel.json` redirige toutes les routes vers `index.html` pour que Vue Router fonctionne en production.
- **Navbar** : transparente sur fond hero, devient blanche avec ombre dès que `window.scrollY > 60px`.
- **Titre de page** : mis à jour dynamiquement via `router.beforeEach` (format : `"Titre — Plomberie du Sud"`).
- **Alias `@`** : pointe vers `src/` — utiliser `@/lib/supabase.js`, `@/components/...` etc.
