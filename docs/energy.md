# Stations et énergie

Les opérations sont enregistrées hors ligne dans SQLite.

## Recharge électrique

- Le montant réellement facturé est prioritaire.
- Une estimation peut être calculée à partir de l'énergie délivrée et du prix au kWh.
- Avec le SOC connu, l'énergie estimée est `capacité utile × (SOC final − SOC initial)`.
- La cagnotte est séparée du décaissement réel.
- Le coût économique net est le montant payé moins la valeur de la cagnotte acquise.

## Carburant

Les pleins conservent la quantité, le prix, le total payé et le kilométrage. Les coûts sont calculés en centimes entiers.

## Stations et tarifs

Les stations et tarifs sont entièrement manuels dans le MVP. Aucun tarif d'opérateur n'est présenté comme actuel sans donnée saisie ou vérifiée par l'utilisateur.
