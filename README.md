# FIED PRO SENEGAL — démarrage

Prototype de l'interface publique : présentation, parcours candidat, préinscription de démonstration et zone de vérification fictive.

## Publication GitHub Pages
1. Créer le dépôt `fied-pro-senegal`.
2. Ajouter tous les fichiers à la racine du dépôt.
3. Aller dans **Settings → Pages**.
4. Choisir **Deploy from a branch**, branche `main`, dossier `/ (root)`, puis **Save**.
5. GitHub affichera l'adresse publique du site après publication.

## Limites importantes
Cette version est une maquette front-end. Elle n'enregistre pas les candidatures, ne traite aucun paiement et ne délivre aucune certification réelle. Ne collectez pas de données personnelles avec cette version.

## Étapes suivantes
Connecter Supabase (authentification, base de données et politiques RLS), ajouter un backend sécurisé pour les examens, intégrer le paiement Wave avec confirmation serveur, puis générer des attestations PDF et QR codes reliés à un registre officiel.

Ne jamais publier de clé secrète, clé `service_role`, mot de passe ou donnée personnelle dans le dépôt.
