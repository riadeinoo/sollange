# Kraya — base de données de location de voitures

> Brief 12 · Sprint 4 · *mehdaoui riad* · *12/15/2026*

## 1. Présentation

Kraya est une agence de location de voitures qui nécessitait de centraliser et fiabiliser la gestion de sa flotte, de ses clients, des réservations, des paiements et des entretiens (en remplacement de fichiers plats non normalisés). Ce dépôt contient le modèle relationnel complet sous **MySQL**, incluant les scripts de création du schéma (`schema.sql`), le peuplement des données nettoyées (`seed.sql`) ainsi que les requêtes métier d'analyse et d'exploitation (`queries.sql`).

## 2. Installation

SGBD choisi : MySQL

```bash
# commandes pour créer la base puis exécuter les scripts
# ex. mysql -u root -p < schema.sql
#     mysql -u root -p kraya < seed.sql
#     mysql -u root -p kraya < queries.sql
```

## 3. Modélisation

### Entités et attributs



### Relations et cardinalités

Relation,Cardinalité,Clé étrangère
client → reservation,1:N,reservation.client_id → client.id
vehicule → reservation,1:N,reservation.vehicule_id → vehicule.id
reservation → paiement,1:N,paiement.reservation_id → reservation.id
vehicule → entretien,1:N,entretien.vehicule_id → vehicule.id

### ERD

![ERD]("C:\\Users\\pc\\Desktop\\BoogerAids Sollange\\ERD.png")

La relation N:N entre client et vehicule (un client peut louer plusieurs véhicules au fil du temps, et un véhicule peut être loué par plusieurs clients) est résolue par la table pivot reservation. Elle possède sa propre clé primaire (id) pour autoriser plusieurs locations distinctes du même couple client/véhicule à des dates différentes, tout en portant les attributs propres à la transaction (date_debut, date_fin, prix_jour_centimes, caution_centimes, statut) et en servant de référence aux paiements

## 4. Choix de modélisation (au moins 3, justifiés)

1. Choix : Stockage de tous les montants financiers en centimes via des entiers (prix_jour_centimes, caution_centimes, montant_centimes, cout_centimes en INT) plutôt qu'en FLOAT ou DOUBLE. Pourquoi : Éviter les erreurs d'arrondi inhérentes aux nombres à virgule flottante lors des calculs comptables (chiffre d'affaires, sommes encaissées, coûts d'entretien) et garantir une précision exacte au centime près.

2. Choix : Duplication de l'attribut prix_jour_centimes dans la table reservation en plus de la table vehicule. Pourquoi : Historiser le tarif appliqué au moment de la réservation. Si le tarif catalogue d'un véhicule évolue ultérieurement dans vehicule, les anciennes réservations et le chiffre d'affaires historique restent intacts et exacts.

3. Choix : Utilisation de clés primaires techniques auto-incrémentées (id INT) sur toutes les tables plutôt que des clés naturelles (comme immatriculation ou telephone). Pourquoi : Faciliter les jointures sur des entiers indexés plus performants, et permettre la modification d'une donnée métier (ex. changement de numéro de téléphone d'un client ou ré-immatriculation) sans casser l'intégrité référentielle.

## 5. Contraintes d'intégrité

Table,Contrainte,"Type (PK, FK, NOT NULL, UNIQUE, DEFAULT, CHECK)",Règle de gestion
client,id,PK (AUTO_INCREMENT),RG-01 : Chaque client est identifié de manière unique.
client,telephone,"UNIQUE, NOT NULL (CHAR(10))",RG-02 : Un numéro de téléphone à 10 chiffres ne peut être associé qu'à un seul client.
client,"nom, prenom",NOT NULL,RG-03 : L'identité complète du client est obligatoire.
vehicule,id,PK (AUTO_INCREMENT),RG-04 : Chaque véhicule du parc possède un identifiant interne unique.
vehicule,immatriculation,"UNIQUE, NOT NULL",RG-05 : Deux véhicules ne peuvent pas partager la même plaque d'immatriculation.
vehicule,"prix_jour_centimes, kilometrage","CHECK (>= 0), NOT NULL",RG-06 : Le tarif journalier et le kilométrage d'un véhicule ne peuvent pas être négatifs.
reservation,"client_id, vehicule_id","FK (ON DELETE RESTRICT), NOT NULL",RG-07 : Toute réservation doit être rattachée à un client et un véhicule existants.
reservation,"date_debut, date_fin","CHECK (date_fin >= date_debut), NOT NULL",RG-08 : La date de fin de location doit être postérieure ou égale à la date de début.
reservation,statut,"DEFAULT 'en_attente', CHECK","RG-09 : Le statut d'une réservation appartient à une liste contrôlée (en_attente, confirmee, en_cours, terminee, annulee)."
paiement,reservation_id,"FK (ON DELETE RESTRICT), NOT NULL",RG-10 : Chaque paiement doit être lié à une réservation valide.
paiement,montant_centimes,"CHECK (montant_centimes > 0), NOT NULL",RG-11 : Le montant d'un encaissement doit être strictement positif.
entretien,vehicule_id,"FK (ON DELETE RESTRICT), NOT NULL",RG-12 : Tout entretien concerne un véhicule enregistré dans la flotte.

**Suppression d'un véhicule référencé :** *refusée ou en cascade ? Quelle règle, pourquoi ?*

## 6. Nettoyage des données brutes

| Fichier | Anomalie repérée | Décision (corrigée / écartée) | Justification |
|---|---|---|---|
| | | | |

## 7. Jeu d'essai

| Table | Nombre de lignes |
|---|---|
| client | |
| vehicule | |
| reservation | |
| paiement | |
| entretien | |

**Tests d'erreur provoqués :**
- Insertion d'une immatriculation en double → *message d'erreur obtenu + capture*
- Suppression d'une ligne référencée → *comportement obtenu + capture*

## 8. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | |
| 2 | Réservations d'un client (modèle, immatriculation) | |
| 3 | Chiffre d'affaires par mois | |
| 4 | Clients sans réservation | LEFT JOIN |
| 5 | Véhicules au-dessus du prix moyen | |
| 6 | Réservations par statut | GROUP BY |
| 7 | Clients avec plus de 2 réservations | HAVING |
| 8 | Total encaissé par véhicule | |
| 9 | Entretiens prévus dans 30 jours | |
| 10 | Top 3 des véhicules les plus loués | LIMIT |

## 9. Difficultés rencontrées

*Problème → recherche effectuée → solution.*

## 10. Captures

*Résultats de requêtes, messages d'erreur, ERD.*
