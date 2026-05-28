# Sandbox Rails — usage pédagogique

Ce dossier est une **application Rails 8 fonctionnelle** utilisée comme **environnement d'exercices ciblés** pour consolider les concepts Rails (callbacks, queries, validations, associations, scopes, enums, etc.).

> **Historique** : anciennement `~/code/sandbox_s1/` (repo `ChrisCroc/sandbox_s1`). **Renommé le 28 mai 2026** en `~/code/sandbox/rails/` (repo `ChrisCroc/sandbox-rails`) pour s'intégrer dans la structure multi-techno de [`~/code/sandbox/`](../).

## Organisation des exos

Les exos vivent dans l'app Rails existante, avec une **convention de préfixe `exo_`** pour les distinguer des modèles "structurels" du scaffold initial.

```
app/models/
├── exo_callback_garment.rb      # exos sur les callbacks
├── exo_query_outfit.rb          # exos sur les queries
└── exo_assoc_user_outfit.rb     # exos sur associations avancées

test/models/
├── exo_callback_garment_test.rb
├── exo_query_outfit_test.rb
└── exo_assoc_user_outfit_test.rb
```

## Conventions

- **1 modèle par concept testé**
- **1 test Minitest par modèle d'exo** (toujours rouge avant d'être vert)
- **Préfixe `exo_`** systématique (modèles, tests, migrations)
- **Migrations dédiées** : `db/migrate/YYYYMMDDHHMMSS_create_exo_<concept>.rb`
- **Commits** : message en anglais, format `exo(<concept>): <short desc>` (ex: `exo(callbacks): add before_save normalize_name on Garment`)

## Lancer les exos

```bash
cd ~/code/sandbox/rails
bin/rails db:migrate              # appliquer les migrations d'exos
bin/rails console                 # tester en console
bin/rails test test/models/exo_<concept>_test.rb
```

## Voir aussi

- [README parent](../README.md) — index général de la sandbox
- [README.md Rails](./README.md) — README standard généré par Rails
- [`PLANNING.md` Nine to Fine](/Users/chriscroc/code/nine_to_fine/PLANNING.md) — règles pédagogiques
