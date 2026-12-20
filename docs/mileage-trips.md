# Barèmes IK et déplacements

Le moteur IK est indépendant de Flutter. Il calcule les montants en centimes à partir de distances en mètres et de tarifs en micro-euros par kilomètre.

Trois modes sont préparés:

- manuel: montant fixe et tarif kilométrique;
- entreprise: tranches, montant fixe et plafond;
- fiscal: montant calculé à partir d'un référentiel importé ou saisi, sans valeur officielle intégrée sans source.

Chaque déplacement conserve un snapshot JSON du barème utilisé, du tarif et de la date de calcul. Une modification ultérieure du barème ne modifie pas les anciens trajets.
