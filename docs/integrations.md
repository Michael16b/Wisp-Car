# Intégrations véhicule et 3D

## Catalogue électrique

La recherche électrique interroge le catalogue public [EVDB](https://github.com/gaia-charge/evdb), qui fournit des variantes, la capacité utile et l’autonomie WLTP. Le projet EVDB publie ces données sous licence CC BY-SA 4.0; l’écran de recherche crédite cette source. Les valeurs sont indicatives et peuvent varier selon le pays et la version de finition. En cas d’indisponibilité, la recherche de marque/modèle utilise vPIC/NHTSA.

## Modèles Sketchfab

L’application cherche une maquette publique correspondante dans l’API Sketchfab puis ouvre son viewer intégré sur Android, iOS et macOS. Les autres plateformes conservent l’illustration locale animée.

Pour autoriser aussi l’accès aux modèles du compte Sketchfab de l’utilisateur :

1. Créer une application OAuth dans [Sketchfab Developers](https://sketchfab.com/developers/oauth).
2. Enregistrer l’URL de retour autorisée dans la configuration OAuth.
3. Dans Wisp Car, ouvrir **Réglages → Services connectés** et renseigner le Client ID ainsi que l’URI de redirection.

Le client ID n’est pas un secret. Le jeton d’accès obtenu après consentement reste stocké sur l’appareil. Sans ces deux valeurs, l’aperçu public reste disponible et l’écran de connexion propose d’ouvrir les réglages.

## Open Charge Map

La clé Open Charge Map se renseigne dans **Réglages → Services connectés**. L’application la demande lorsqu’une recherche distante est lancée sans clé configurée.

## Immatriculations françaises

Le SIV n’expose pas d’API publique libre pour rechercher n’importe quelle plaque. L’accès direct aux données SIV est soumis à autorisation/licence; l’API FranceConnect officielle est réservée à des cas d’usage et profils admissibles. Wisp Car conserve donc la plaque facultative saisie par son propriétaire et ne prétend pas effectuer de décodage SIV sans fournisseur autorisé.
