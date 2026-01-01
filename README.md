# Système de Gestion de Clinique Médicale 🏥

Projet de conception et d'administration de base de données relationnelle avancée sous **PostgreSQL**. Ce dépôt démontre l'application des principes d'ingénierie des données : de la modélisation théorique à l'optimisation des performances en production.

## 📋 Périmètre Fonctionnel

Le système gère le flux opérationnel d'un réseau de cliniques :
* **Parcours Patient** : Suivi administratif, historique médical et couverture assurance.
* **Planification** : Gestion centralisée des rendez-vous, allocation des ressources (salles, médecins).
* **Ressources Humaines** : Contrats multi-sites des praticiens.
* **Analytics** : Suivi de l'activité par établissement et par spécialité.

## 🛠️ Compétences Techniques

### 1. Conception & Normalisation
* **Modélisation** : Passage rigoureux du MCD au MLD.
* **Normalisation** : Schéma normalisé en **3NF** et **BCNF** pour garantir l'intégrité des données et éliminer les redondances.

### 2. SQL Avancé
* **Requêtes complexes** : Utilisation de jointures multiples, sous-requêtes corrélées et agrégations.
* **Comparaison de plans d'exécution** : Analyse de performance entre différentes approches syntaxiques (JOIN vs IN vs EXISTS).

### 3. Performance & Optimisation
* **Indexation B-Tree** : Stratégie d'indexation ciblée sur les prédicats de recherche fréquents.
* **Vues Matérialisées** : Pré-calcul des statistiques lourdes pour soulager le moteur transactionnel.
* **Clustering** : Optimisation du stockage physique pour les requêtes basées sur des plages de dates.

## 📂 Structure du Dépôt

```text
/sql
├── 01_schema.sql        # DDL : Tables, Clés Primaires/Étrangères, Contraintes
├── 02_seed.sql          # DML : Jeu de données de test cohérent
├── 03_queries.sql       # DQL : 5 scénarios métiers (3 variantes par requête)
└── 04_optimize.sql      # DCL/Tuning : Index, Vues, Clusters