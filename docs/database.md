# Base de données

Wisp Car utilise SQLite via Drift.

## Schéma versionné

La version actuelle du schéma est 1. Elle contient les entités principales:

- `vehicles`
- `mileage_scales`
- `mileage_scale_brackets`
- `trips`
- `operators`
- `stations`
- `tariffs`
- `charging_sessions`
- `fuel_sessions`
- `loyalty_programs`
- `loyalty_transactions`
- `vehicle_expenses`
- `settings`
- `data_imports`
- `audit_logs`

## Règles de précision

Les montants sont stockés en centimes. Les tarifs unitaires utilisent des micro-euros. Les distances sont stockées en mètres et les énergies en Wh. Les pourcentages de batterie utilisent des millièmes pour éviter les doubles dans les calculs financiers.

## Migrations

Toute modification ultérieure du schéma doit augmenter `schemaVersion` et être testée avec une base existante. Les sauvegardes restent un format JSON versionné distinct du schéma SQLite.

## Fichiers

Le fichier local est nommé `wisp_car.sqlite` dans le dossier documents de l'application.
