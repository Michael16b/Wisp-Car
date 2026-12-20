<div align="center">
  <img src="docs/assets/wisp-car-icon.svg" alt="Wisp Car" width="180">

  # Wisp Car

  **Pilotez vos coûts. Mesurez vos revenus. Comprenez vraiment votre voiture.**

  Application mobile offline-first dédiée aux indemnités kilométriques, aux dépenses automobiles, à l'énergie, aux cagnottes fidélité et à la rentabilité réelle des déplacements.

  [![CI](https://github.com/Michael16b/Wisp-Car/actions/workflows/ci.yml/badge.svg)](https://github.com/Michael16b/Wisp-Car/actions/workflows/ci.yml)
  [![Multi-platform builds](https://github.com/Michael16b/Wisp-Car/actions/workflows/build.yml/badge.svg)](https://github.com/Michael16b/Wisp-Car/actions/workflows/build.yml)
  [![License](https://img.shields.io/badge/license-MIT-36D399)](LICENSE)
  [![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20Desktop%20%7C%20Web-55C8E8)](#plateformes)
</div>

---

## Pourquoi Wisp Car

Wisp Car centralise les informations nécessaires pour répondre à une question simple mais difficile à calculer: **mon véhicule professionnel me rapporte-t-il réellement de l'argent ?**

L'application distingue clairement:

- les indemnités calculées;
- les remboursements réellement encaissés;
- les dépenses payées;
- les avantages fidélité acquis;
- la rentabilité économique complète du véhicule.

Aucune valeur fiscale, tarifaire ou de marque n'est inventée. Les données officielles doivent être importées ou saisies avec leur date de validité.

## Aperçu

<div align="center">
  <img src="docs/assets/wisp-car-logo.svg" alt="Logo officiel Wisp Car" width="760">
</div>

### Captures de l'application

<table>
  <tr>
    <td><img src="docs/assets/screenshots/dashboard-mobile.png" alt="Dashboard Wisp Car" width="280"></td>
    <td><img src="docs/assets/screenshots/trips-mobile.png" alt="Trajets Wisp Car" width="280"></td>
    <td><img src="docs/assets/screenshots/energy-mobile.png" alt="Énergie Wisp Car" width="280"></td>
    <td><img src="docs/assets/screenshots/statistics-mobile.png" alt="Statistiques Wisp Car" width="280"></td>
  </tr>
  <tr>
    <td align="center"><b>Accueil</b></td>
    <td align="center"><b>Trajets</b></td>
    <td align="center"><b>Énergie</b></td>
    <td align="center"><b>Statistiques</b></td>
  </tr>
</table>

## Fonctionnalités

| Domaine | Fonctionnalités disponibles |
|---|---|
| Véhicules | Multi-véhicules, électrique/thermique/hybride, archivage, restauration, caractéristiques batterie/réservoir |
| Indemnités | Modes manuel, entreprise et fiscal préparé, tranches, plafonds, arrondis et snapshots historiques |
| Déplacements | Création, modification, suppression, duplication préparée, filtres et historique détaillé |
| Énergie | Recharges, pleins, stations, tarifs manuels, coût au kWh, coût aux 100 km |
| Fidélité | Gains, utilisations, expirations, corrections, solde disponible et valeur économique |
| Rentabilité | Trésorerie, économique nette et coût économique complet |
| Statistiques | Agrégats par période, filtre véhicule, consommation, kilométrage, dépenses et cagnottes |
| Sauvegarde | Export JSON complet, restauration validée avec confirmation, CSV trajets/dépenses/fidélité |
| Offline | SQLite local, aucun compte obligatoire, aucun backend nécessaire |

## Architecture

```mermaid
flowchart LR
    UI[Presentation] --> APP[Application / Providers]
    APP --> DOMAIN[Domain Engines]
    APP --> REPO[Repositories]
    REPO --> DB[(SQLite / Drift)]
    DOMAIN --> MONEY[Centimes / Micro-euros / Wh / mètres]
```

```text
lib/
├── app/                 Application, thème, routes
├── core/                Base Drift, widgets, utilitaires
├── features/            Modules fonctionnels
│   ├── vehicles/
│   ├── mileage/
│   ├── trips/
│   ├── charging/
│   ├── fuel/
│   ├── loyalty/
│   ├── profitability/
│   ├── statistics/
│   ├── history/
│   └── backup/
└── integrations/        Adaptateurs externes futurs
```

Les moteurs financiers sont indépendants de Flutter et testables séparément.

## Plateformes

| Plateforme | État |
|---|---|
| Android | APK debug/profile/release construits localement |
| iOS | Projet Xcode configuré; build signé Apple réservé au compte développeur |
| macOS | Projet macOS ajouté; build GitHub Actions macOS prévu |
| Windows | Projet desktop ajouté; build GitHub Actions Windows prévu |
| Linux | Projet desktop ajouté; build GitHub Actions Linux prévu |
| Web | Cible préparée; compilation web actuellement bloquée par les bindings natifs SQLite FFI |

## Stack technique

- **Flutter / Dart** — application mobile et desktop
- **Riverpod** — état réactif
- **go_router** — navigation
- **Drift / SQLite** — persistance locale
- **fl_chart** — graphiques prévus
- **Freezed / json_serializable** — modèles lorsque nécessaire
- **GitHub Actions** — CI, builds multi-plateformes et releases

## Installation

### Prérequis

- Flutter 3.35.3 ou version compatible
- Dart 3.9.2 ou version compatible
- Android SDK pour Android
- Xcode pour iOS/macOS
- Visual Studio C++ pour Windows desktop
- Linux GTK/CMake pour Linux desktop

### Lancement

```bash
flutter pub get
flutter run
```

## Qualité

```bash
flutter analyze
flutter test
flutter test --coverage
flutter build apk --debug
flutter build apk --profile
flutter build apk --release
```

Les tests actuels couvrent les IK, recharges, carburants, fidélité, rentabilité, véhicules, trajets, statistiques et sauvegardes.

## Sauvegarde

- Format JSON versionné: `wisp-car-backup` version 1.
- Validation avant restauration.
- Confirmation obligatoire avant remplacement des données locales.
- Exports CSV trajets, dépenses et fidélité.
- Données enregistrées hors ligne dans SQLite.

Voir [docs/backup.md](docs/backup.md).

## CI/CD

| Workflow | Déclenchement | Résultat |
|---|---|---|
| `ci.yml` | push / pull request | analyse, format, tests et couverture |
| `build.yml` | push `main` ou manuel | artifacts Android APK, iOS unsigned, macOS, Windows et Linux |
| `release.yml` | tag `v*` ou manuel | GitHub Release avec les exécutables Android, iOS unsigned, macOS, Windows et Linux |
| `dependency-review.yml` | pull request | revue des dépendances |
| Dependabot | hebdomadaire | mises à jour Dart/Pub et GitHub Actions |

Après chaque build réussi sur `main`, les fichiers sont publiés automatiquement sur [la page de téléchargement Wisp Car](https://michael16b.github.io/Wisp-Car/). Android, Windows, macOS, Linux et l’archive iOS non signée y sont proposés par lien direct.

Après avoir poussé un tag `v*`, ouvrez GitHub Releases pour télécharger les exécutables attachés.

Voir [docs/ci-cd.md](docs/ci-cd.md).

## Documentation

- [Architecture](docs/architecture.md)
- [Base de données](docs/database.md)
- [Règles métier](docs/business-rules.md)
- [Calculs financiers](docs/financial-calculations.md)
- [Véhicules](docs/vehicles.md)
- [IK et déplacements](docs/mileage-trips.md)
- [Fidélité et rentabilité](docs/loyalty-profitability.md)
- [Statistiques et historique](docs/statistics-history.md)
- [Sauvegarde](docs/backup.md)
- [CI/CD](docs/ci-cd.md)
- [Roadmap](docs/roadmap.md)

## Confidentialité

Wisp Car fonctionne localement. Les données financières restent sur l'appareil. Aucun compte, backend, télémétrie financière ou synchronisation automatique n'est requis par le cœur de l'application.

## Contribuer

Les contributions sont les bienvenues sous réserve de préserver la précision financière, l'historisation des transactions et les tests des moteurs métier.

```bash
git clone https://github.com/Michael16b/Wisp-Car.git
cd Wisp-Car
flutter pub get
flutter run
```

## Licence

Distribué sous licence MIT. Voir [LICENSE](LICENSE).
