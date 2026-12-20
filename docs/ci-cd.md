# CI et builds automatisés

## CI

Le workflow `ci.yml` s’exécute sur les push vers `main` et les pull requests. Il vérifie:

- format Dart;
- analyse statique;
- tests avec couverture;
- résolution des dépendances.

## Builds

Le workflow `build.yml` construit:

- Android debug, profile et release;
- iOS non signé sur macOS;
- macOS release;
- Windows release;
- Linux release;
- web release.

Les artifacts sont téléversés sur GitHub Actions. iOS reste non signé: une signature Apple requiert les certificats et secrets du compte développeur.

À la fin de chaque build réussi sur `main`, `pages.yml` récupère les artifacts du run correspondant et les publie dans `docs/downloads` sur GitHub Pages. La page [Wisp Car](https://michael16b.github.io/Wisp-Car/) offre ainsi les liens directs vers les builds les plus récents, sans passer par l’interface Actions. Les fichiers restent disponibles sur Pages jusqu’au prochain déploiement. L’archive iOS n’est pas signée et nécessite une signature développeur pour l’installation.

## Release

Le workflow `release.yml` se déclenche sur les tags `v*` et publie un APK Android, une archive web et des notes de release automatiques.

## Maintenance

Dependabot surveille les paquets Pub et les actions GitHub chaque semaine. Dependency Review bloque les pull requests présentant une dépendance à criticité élevée.
