# Wisp Car

Application mobile offline-first de gestion des indemnités kilométriques, dépenses automobiles, recharges, carburants, fidélité et rentabilité.

## Technologies

- Flutter et Dart
- Riverpod
- go_router
- Drift / SQLite
- fl_chart
- Freezed et json_serializable

## Prérequis

- Flutter 3.35 ou compatible
- Dart 3.9 ou compatible
- Android SDK
- macOS/Xcode pour iOS

## Installation

```bash
flutter pub get
flutter run
```

## Qualité

```bash
flutter analyze
flutter test
```

## Structure

- `lib/app` : application, thèmes et navigation
- `lib/core` : utilitaires, types financiers et composants
- `lib/features` : modules fonctionnels
- `lib/integrations` : adaptateurs externes futurs
- `docs` : architecture et règles produit

## État d'avancement

- Phase 1 terminée : projet Android/iOS, dépendances, thèmes clair/sombre, navigation à cinq entrées et documentation initiale.
- Phase 2 terminée : schéma Drift version 1 avec les tables métier principales, repositories véhicules/settings et persistance SQLite testée.
- Phase 3 terminée : création, modification, archivage, restauration et suppression des véhicules électriques, thermiques et hybrides, avec persistance locale.
- Phase 4 terminée : moteur IK, snapshots historiques et gestion locale des déplacements.
- Phase 5 terminée : opérateurs, stations, tarification, recharges, carburants et moteurs énergétiques.
- Phase 6 terminée : registre de fidélité, dépenses véhicule et trois indicateurs de rentabilité.
- Phase 7 terminée : dashboard local, agrégats filtrables, statistiques énergétiques et historique unifié.
- Phase 8 terminée : sauvegarde JSON versionnée, restauration confirmée, exports CSV et plateformes supplémentaires préparées.
- CI GitHub Actions: analyse, formatage, tests, couverture, revue dépendances, builds Android/iOS/macOS/Windows/Linux/web et releases sur tag.

Voir [docs/backup.md](docs/backup.md) et [docs/ci-cd.md](docs/ci-cd.md).
- Phase 4 terminée : moteur IK testé, barèmes manuels, snapshots historiques et gestion locale des déplacements.
- Phase 5 terminée : stations locales, recharges, pleins, tarifs configurables manuellement et calculs énergie/carburant testés.
- Les données du tableau de bord restent locales et vides jusqu'à ce que l'utilisateur configure ses véhicules et opérations.

Voir [docs/roadmap.md](docs/roadmap.md).
