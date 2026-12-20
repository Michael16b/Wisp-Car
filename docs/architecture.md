# Architecture

Wisp Car utilise une architecture modulaire inspirée de Clean Architecture.

- `lib/app` : application, thème et navigation.
- `lib/core` : types financiers, utilitaires et composants réutilisables.
- `lib/features` : modules fonctionnels séparés en `domain`, `data` et `presentation`.
- `lib/integrations` : adaptateurs futurs pour les services externes.

Le stockage local reposera sur Drift et SQLite. Les moteurs de calcul ne dépendront pas de Flutter. Les données officielles ou tarifaires ne seront jamais fabriquées: les barèmes absents devront être saisis ou importés par l’utilisateur.
