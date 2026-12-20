# Sauvegarde et export

## Sauvegarde JSON

La sauvegarde utilise le format versionné `wisp-car-backup`, version 1. Elle exporte les 15 tables Drift principales dans un fichier JSON local.

Avant restauration, le fichier est validé: format, version et présence de toutes les tables. La restauration exige une confirmation explicite de l’utilisateur et remplace les données locales dans une transaction SQLite.

Les sauvegardes locales sont stockées dans le dossier documents de l’application. Le chiffrement pourra être ajouté après validation du format.

## Exports CSV

Les exports disponibles sont:

- déplacements;
- dépenses véhicule;
- transactions fidélité.

Les CSV échappent les virgules, guillemets et sauts de ligne.

## Chemins

Cette fonctionnalité fonctionne hors ligne. Aucun backend ou compte utilisateur n’est nécessaire.
