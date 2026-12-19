# FIED PRO SENEGAL

Plateforme de professionnalisation des enquêteurs de terrain : candidature, paiement de dossier, validation administrative, formation, évaluations et attestations.

## Fonctionnalités préparées

- Site vitrine au style ivoire et vert, avec le logo officiel FIED PRO SENEGAL.
- Candidature et authentification par e-mail et mot de passe via Supabase.
- Espace candidat et espace administrateur.
- Frais de dossier : **500 FCFA** via [le lien officiel Wave](https://pay.wave.com/m/M_sn_z1g3MARbvwGb/c/sn/).
- Validation manuelle du paiement et des candidatures par l'administrateur.
- 10 cours pédagogiques détaillés et 10 évaluations de 5 questions chacune.
- Ajout de supports de cours par l'administrateur.
- Modèle d'attestation personnalisé et vérification par numéro.

## Publication du site

Le dépôt est configuré pour GitHub Pages depuis la branche `main`, dossier `/(root)`.

Adresse publique : https://jeanpierreadioumandiaye.github.io/fied-pro-senegal/

## Mise en service Supabase

Les fonctions de compte, de candidature, de validation, de cours, d'examen et d'attestation nécessitent le raccordement du projet Supabase.

Lire le guide détaillé : **[SUPABASE_SETUP.md](SUPABASE_SETUP.md)**.

Ordre d'exécution dans Supabase SQL Editor :
1. `supabase/schema.sql`
2. `supabase/seed.sql`

Compléter ensuite `assets/js/config.js` avec le Project URL, la clé publique Publishable/anon et l'adresse e-mail administrateur.

## Sécurité et limites

- N'inscrire aucun mot de passe, clé secrète Supabase ou clé `service_role` dans GitHub.
- Le site utilise uniquement la clé publique Supabase et les règles RLS.
- Le paiement Wave est lancé par un lien ; sa confirmation reste manuelle dans l'espace administrateur.
- La signature présente sur l'attestation est actuellement textuelle (« FIED PRO SENEGAL — Service de la certification »). La signature manuscrite et le statut officiel de l'attestation devront être confirmés par le responsable habilité.
- Les contenus pédagogiques initiaux sont un socle de formation à faire relire et valider par l'équipe pédagogique avant toute certification professionnelle.
