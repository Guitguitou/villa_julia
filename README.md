# Villa Julia — Espace du conseil syndical

Application Rails (Hotwire/Turbo, sans framework CSS) pour gérer la copropriété
Villa Julia : actions en cours, documents classés par catégorie, échéances,
questions des copropriétaires, budget prévisionnel/réel, et votes du conseil
syndical.

Accès :
- **Conseil syndical** : peut tout créer/modifier (actions, documents,
  échéances, budget, votes, membres) et répondre aux questions.
- **Copropriétaires** : accès en lecture à tout, peuvent poser des questions
  et voter.

## 1. Installer en local

Prérequis : Ruby 3.2, Bundler.

```bash
cd villa_julia
bundle install
bin/rails db:prepare   # crée la base + joue les migrations
bin/rails db:seed      # ajoute des données de démo
bin/rails server
```

Ouvre http://localhost:3000 — comptes de démo (mot de passe `villajulia2026`) :

- `guillaume@villajulia.fr` — conseil syndical
- `sophie@villajulia.fr` — conseil syndical
- `jean@villajulia.fr` — copropriétaire
- `marie@villajulia.fr` — copropriétaire

Pense à changer ces mots de passe (ou supprimer ces comptes de démo) une fois
en production, et à créer les vrais comptes depuis l'écran **Membres**.

## 2. Héberger gratuitement

L'app est volontairement bâtie pour tenir sur des offres gratuites :

| Besoin | Service gratuit conseillé |
|---|---|
| App Rails (web) | [Render](https://render.com) — free web service |
| Base Postgres | [Neon](https://neon.tech) ou [Supabase](https://supabase.com) — free tier |
| Stockage des documents | [Cloudflare R2](https://developers.cloudflare.com/r2/) — 10 Go gratuits, compatible S3 |

### Étapes

1. **Base de données** : crée un projet Neon (ou Supabase), récupère l'URL de
   connexion Postgres (`postgres://...`).
2. **Stockage documents** : crée un bucket Cloudflare R2, génère une clé
   d'accès S3-compatible (endpoint, access key, secret key).
3. **Déploiement Render** :
   - Crée un compte Render, "New Web Service", connecte le repo Git.
   - Build command : `bundle install && bin/rails assets:precompile`
   - Start command : `bin/rails server`
   - Variables d'environnement à renseigner :
     - `DATABASE_URL` → l'URL Postgres de Neon/Supabase
     - `RAILS_ENV=production`
     - `RAILS_SERVE_STATIC_FILES=true`
     - `SECRET_KEY_BASE` → génère-la en local avec `bin/rails secret`
     - `R2_ENDPOINT`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_BUCKET`
     - `APP_HOST` → ton domaine Render (ex: `villa-julia.onrender.com`)
4. Une fois déployé, lance les migrations depuis le shell Render :
   `bin/rails db:migrate` puis, si tu veux les données de démo,
   `bin/rails db:seed`.

Limite du plan gratuit Render : le service "s'endort" après 15 min
d'inactivité (le premier accès prend alors ~30s à se réveiller). Pour une
copropriété de quelques dizaines de foyers avec un usage occasionnel, c'est
largement suffisant.

### Alternative auto-hébergée

Si tu préfères, l'app tourne aussi très bien sur un petit VPS (Hetzner CX22 à
quelques euros/mois) avec Kamal, comme tes autres projets — dans ce cas tu
peux garder Active Storage en local (`config.active_storage.service = :local`)
plutôt que R2.

## 3. Ce que couvre cette v1

- ✅ Actions/tâches (statut, priorité, responsable, échéance)
- ✅ Documents classés par catégorie (devis, contrats, assurances...)
- ✅ Échéances (contrats, assurances, AG, garanties) avec alerte "urgent"
- ✅ Questions des copropriétaires + réponses du conseil syndical
- ✅ Budget prévisionnel / réel par exercice et par poste
- ✅ Votes du conseil syndical avec options multiples et résultats en direct
- ✅ Gestion des membres (conseil syndical / copropriétaires)

## 4. Prochaines pistes (v2)

- Notifications email (Brevo, comme sur Vitalthéa) quand une échéance
  approche ou qu'une question reçoit une réponse
- Export PDF du budget ou d'un PV
- Tantièmes par lot + calcul automatique de répartition des charges
- Pièce jointe multiple par document (actuellement un seul fichier par doc)
