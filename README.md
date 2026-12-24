# Café — La pause de Noël

Application responsive de commande de boissons chaudes avec React, TypeScript, Vite et Supabase.

## Développement local
1. Copier `.env.example` vers `.env.local`.
2. Renseigner `VITE_SUPABASE_URL` et `VITE_SUPABASE_PUBLISHABLE_KEY` depuis Supabase → Project Settings → API.
3. Installer les dépendances avec `npm install`.
4. Lancer `npm run dev`.

La base Supabase du projet **cafe** est créée avec la migration `supabase/migrations/202612240001_create_orders.sql`.

## Déploiement GitHub Pages
Le dépôt publie automatiquement le site avec GitHub Actions à chaque mise à jour de la branche `main`.

Dans GitHub, ouvrir **Settings → Secrets and variables → Actions → Variables** et créer ces deux variables de dépôt :
- `VITE_SUPABASE_URL` = `https://umsjneuildbgxskviypa.supabase.co`
- `VITE_SUPABASE_PUBLISHABLE_KEY` = la clé publishable du projet Supabase **cafe**.

Ensuite, ouvrir **Settings → Pages** et sélectionner **GitHub Actions** comme source de publication. Le site sera disponible à :
`https://open-lab-1.github.io/cafe/`

L'espace administrateur utilise une route par hash :
`https://open-lab-1.github.io/cafe/#/admin`

## Compte administrateur
Créer un utilisateur dans Supabase Authentication, puis lui attribuer `{"role":"admin"}` dans **app_metadata** (Authentication → Users → utilisateur → Edit app metadata). Ne pas utiliser `user_metadata`. L'utilisateur doit se reconnecter pour recevoir le nouveau claim JWT.

La RLS réserve la lecture, la modification et la suppression aux utilisateurs authentifiés dont le JWT porte `app_metadata.role = admin`. Les visiteurs anonymes peuvent uniquement insérer une commande en attente.

## Sécurité
La clé publishable Supabase est conçue pour être utilisée dans le navigateur avec RLS correctement configurée. Ne jamais exposer de clé `service_role` ou de clé secrète dans une variable `VITE_*`.
