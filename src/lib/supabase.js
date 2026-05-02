import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL
const key = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!url || !key) {
  console.warn(
    '[Plomberie du Sud] Variables Supabase non configurées.\n' +
    'Copiez .env.example en .env et renseignez vos identifiants Supabase.'
  )
}

export const supabase = (url && key) ? createClient(url, key) : null
