-- ============================================================
-- Plomberie du Sud — Schéma Supabase
-- Exécuter dans l'éditeur SQL de votre projet Supabase
-- ============================================================

-- Table des demandes de devis
CREATE TABLE IF NOT EXISTS devis (
  id             UUID        DEFAULT gen_random_uuid() PRIMARY KEY,
  nom            VARCHAR(100) NOT NULL,
  prenom         VARCHAR(100) NOT NULL,
  email          VARCHAR(255) NOT NULL,
  telephone      VARCHAR(20)  NOT NULL,
  type_service   VARCHAR(100),
  description    TEXT,
  adresse        VARCHAR(255),
  code_postal    VARCHAR(10),
  ville          VARCHAR(100),
  date_souhaitee DATE,
  urgence        BOOLEAN     DEFAULT FALSE,
  statut         VARCHAR(50) DEFAULT 'nouveau',  -- nouveau | en_cours | traite
  created_at     TIMESTAMPTZ DEFAULT NOW()
);

-- Sécurité : Row Level Security activée
ALTER TABLE devis ENABLE ROW LEVEL SECURITY;

-- Autoriser les insertions publiques (formulaire de contact)
CREATE POLICY "Insertions publiques" ON devis
  FOR INSERT TO anon
  WITH CHECK (true);

-- Lecture et mise à jour réservées aux utilisateurs authentifiés (admin)
CREATE POLICY "Lecture admin" ON devis
  FOR SELECT TO authenticated
  USING (true);

CREATE POLICY "Mise à jour admin" ON devis
  FOR UPDATE TO authenticated
  USING (true);

-- Index pour tri par date
CREATE INDEX IF NOT EXISTS devis_created_at_idx ON devis (created_at DESC);
CREATE INDEX IF NOT EXISTS devis_statut_idx     ON devis (statut);
