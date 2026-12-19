# Mise en service de FIED PRO SENEGAL

Ce guide active l'authentification, les candidatures, la validation manuelle des paiements, les cours, les tests, les supports pédagogiques et les attestations.

## 1. Créer le projet Supabase

1. Ouvrir https://supabase.com et créer un nouveau projet.
2. Choisir un mot de passe fort pour la base de données et conserver ce mot de passe en lieu sûr.
3. Une fois le projet créé, ouvrir son tableau de bord.
4. Dans le dialogue **Connect** ou dans **Project Settings → API Keys**, relever :
   - le **Project URL** ;
   - la clé **Publishable** (qui commence généralement par `sb_publishable_`) ou l'ancienne clé publique `anon`.
5. Ne jamais copier la clé **Secret** (`sb_secret_`) ou l'ancienne clé `service_role` dans le site web ou dans GitHub. Le navigateur doit utiliser uniquement la clé publique, avec les politiques RLS.

## 2. Créer les tables et les règles de sécurité

1. Dans le dépôt GitHub, ouvrir `supabase/schema.sql`.
2. Copier l'intégralité du fichier.
3. Dans Supabase, ouvrir **SQL Editor → New query**.
4. Coller le contenu et cliquer sur **Run**.
5. Vérifier que l'exécution se termine sans erreur.

Ce script crée les tables de profils, candidatures, paiements, cours, inscriptions, supports, évaluations, tentatives et attestations. Il configure également les fonctions de validation et les politiques d'accès. Le stockage privé `fied-course-materials` est créé avec une limite de 20 Mo par fichier.

## 3. Charger les 10 cours et les 10 tests

Après l'exécution réussie du schéma :

1. Ouvrir `supabase/seed.sql` dans GitHub.
2. Copier tout le fichier.
3. Coller son contenu dans une nouvelle requête du **SQL Editor**.
4. Cliquer sur **Run**.

Le jeu initial contient :
- 10 cours détaillés, chacun avec des objectifs pédagogiques et trois leçons ;
- 10 évaluations, chacune avec cinq questions à choix multiples (50 questions au total) ;
- un seuil de réussite de 70 % par évaluation ;
- des corrigés stockés séparément des questions visibles par les candidats.

Les attestations sont délivrées par l'administrateur après validation du dossier et réussite aux dix évaluations publiées.

## 4. Créer le compte administrateur

1. Dans Supabase, ouvrir **Authentication → Users**.
2. Cliquer sur **Add user** (ou l'action équivalente) et créer le compte avec votre adresse e-mail personnelle/professionnelle.
3. Définir vous-même un mot de passe robuste dans Supabase. Ne le partagez pas et ne l'inscrivez jamais dans un fichier GitHub.
4. Une fois le compte créé, ouvrir **SQL Editor** et exécuter la requête ci-dessous en remplaçant l'adresse :

```sql
update public.fied_profiles
set role = 'admin'
where email = 'VOTRE_ADRESSE_EMAIL';
```

5. Vérifier que la requête a modifié une ligne. Le déclencheur de création d'utilisateur doit avoir créé le profil correspondant.

L'identifiant affiché dans l'écran de connexion peut être **JP Ndiaye** ; dans la configuration, cet alias est associé à l'adresse e-mail du compte administrateur. Le mot de passe reste celui que vous avez défini dans Supabase.

## 5. Raccorder le site à Supabase

1. Dans GitHub, ouvrir `assets/js/config.js`, puis cliquer sur le crayon pour modifier le fichier.
2. Remplacer les valeurs vides par les informations de votre projet :

```js
window.FIED_CONFIG = {
  SUPABASE_URL: "https://VOTRE-PROJET.supabase.co",
  SUPABASE_ANON_KEY: "VOTRE_CLE_PUBLISHABLE_OU_ANON",
  ADMIN_LOGIN_ALIAS: "JP Ndiaye",
  ADMIN_EMAIL: "VOTRE_ADRESSE_EMAIL",
  WAVE_PAYMENT_URL: "https://pay.wave.com/m/M_sn_z1g3MARbvwGb/c/sn/",
  APPLICATION_FEE_XOF: 500,
  STORAGE_BUCKET: "fied-course-materials"
};
```

3. Cliquer sur **Commit changes**.
4. Attendre que GitHub Pages republie le site, puis l'actualiser.

La variable appelée `SUPABASE_ANON_KEY` accepte la clé publique **Publishable** actuelle ou l'ancienne clé publique `anon`. Elle ne doit jamais contenir une clé secrète.

## 6. Régler la confirmation des e-mails

Dans les paramètres d'authentification Supabase, vérifier le réglage de confirmation d'adresse e-mail. Si la confirmation est activée, le candidat doit cliquer sur le lien reçu par e-mail avant sa première connexion. Configurer aussi les URL de redirection autorisées pour inclure l'adresse GitHub Pages du site :

`https://jeanpierreadioumandiaye.github.io/fied-pro-senegal/`

## 7. Utilisation de la plateforme

### Pour un candidat
- Créer un compte avec son nom, son e-mail, son téléphone, sa région et son expérience ;
- régler les frais de dossier de 500 FCFA à partir du lien Wave affiché ;
- saisir la référence de transaction reçue ;
- attendre la vérification du paiement et la décision de l'administrateur ;
- après approbation, suivre les cours, ouvrir les supports et passer les évaluations ;
- consulter le modèle d'attestation personnalisé avec le nom enregistré ;
- après réussite aux dix évaluations et émission par l'administrateur, imprimer l'attestation officielle et utiliser son numéro pour la vérification publique.

### Pour l'administrateur
- ouvrir **Mon espace → Administrateur** et se connecter avec l'alias **JP Ndiaye**, l'adresse e-mail configurée et le mot de passe du compte Supabase ;
- contrôler les références de paiement à partir de l'historique Wave ;
- confirmer le paiement, puis approuver ou rejeter le dossier ;
- ajouter de nouveaux cours et téléverser des supports (PDF, Word, PowerPoint, images, MP4, 20 Mo maximum) ou des liens externes ;
- consulter les candidats et émettre une attestation lorsque toutes les conditions sont remplies.

## 8. Vérifications à effectuer avant ouverture au public

- Tester la création d'un candidat avec une adresse e-mail de test.
- Vérifier qu'un candidat non payé ou non approuvé ne voit pas les cours.
- Vérifier qu'un paiement non confirmé ne permet pas d'approuver un dossier.
- Vérifier que l'administrateur peut ajouter puis ouvrir un support pédagogique.
- Faire passer les dix tests avec un compte candidat de test.
- Vérifier que l'attestation affiche le nom exact du compte candidat et que le numéro est reconnu par le vérificateur public.
- Ne publier aucune attestation avant d'avoir défini le responsable habilité à la signer.

## Limites et responsabilités

- Le paiement Wave ouvre le lien de paiement, mais la confirmation du paiement est manuelle. L'administrateur doit comparer la référence et le montant dans l'historique Wave avant de confirmer.
- La mention « FIED PRO SENEGAL » sur l'attestation est actuellement une signature institutionnelle textuelle, pas une signature manuscrite authentifiée. Le responsable habilité devra valider le modèle avant la délivrance officielle.
- Le seuil d'examen est fixé provisoirement à 70 %. Il pourra être adapté par décision de l'administrateur dans la base.
- Les cours initiaux sont des supports pédagogiques de démarrage. Il convient de les faire relire et compléter par l'équipe pédagogique avant de présenter les certificats comme une qualification professionnelle reconnue.
- GitHub Pages sert les fichiers du site publiquement. Seules les informations publiques de configuration doivent y figurer. Ne jamais publier mot de passe, clé secrète Supabase, pièce d'identité ou document candidat.
