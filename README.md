# Café — La pause de Noël

Application de commande de boissons chaudes avec React, TypeScript, Vite et Supabase.

## Installation locale
1. Copier `.env.example` vers `.env.local`.
2. Renseigner `VITE_SUPABASE_URL` et `VITE_SUPABASE_PUBLISHABLE_KEY` depuis Supabase → Project Settings → API.
3. Exécuter le SQL de `supabase/migrations/202612240001_create_orders.sql` dans le SQL Editor Supabase.
4. Lancer `npm install`, puis `npm run dev`.

## Compte administrateur
Créer un utilisateur dans Supabase Authentication, puis lui attribuer `{"role":"admin"}` dans **app_metadata** (Authentication → Users → utilisateur → Edit app metadata). Ne pas utiliser user_metadata. L'utilisateur doit se reconnecter pour recevoir le nouveau claim JWT.

La RLS réserve la lecture, la modification et la suppression aux utilisateurs authentifiés dont le JWT porte `app_metadata.role = admin`. Les visiteurs anonymes peuvent uniquement insérer une commande en attente.

## Déploiement Vercel
Importer le dépôt sur Vercel, ajouter les variables `VITE_SUPABASE_URL` et `VITE_SUPABASE_PUBLISHABLE_KEY`, puis déployer. Le fichier `vercel.json` configure le fallback SPA pour permettre l'accès direct à `/admin`.

## Sécurité
La clé publishable Supabase peut être utilisée côté navigateur avec RLS correctement configurée. Ne jamais exposer de clé `service_role` ou de clé secrète dans une variable `VITE_*`.
