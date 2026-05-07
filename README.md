# 📊 Projet RH Analytics – SQL (PostgreSQL)

---

## 👤 1. Contexte du Projet
Ce projet simule une **mission réelle de Data Analyst SQL** au sein de l'entreprise fictive **DataLendo**, pour le compte du service Ressources Humaines (RH). L'objectif est d'exploiter des données brutes pour fournir des indicateurs stratégiques et des analyses de performance.

### Compétences démontrées :
* **SQL Avancé** (PostgreSQL)
* **Analyse de données RH** & indicateurs de performance (KPI)
* **Structuration de projet Data** (README, documentation)
* **Traduction de besoins business** en requêtes analytiques complexes

---

## 🎯 2. Objectifs Business
Le manager RH a formulé **15 questions spécifiques** résolues exclusivement via SQL pour :

* **Comprendre l'évolution des effectifs** : Suivi des entrées et sorties.
* **Identifier le turnover** : Repérer les départements à risque.
* **Évaluer la performance** : Analyser les scores et objectifs atteints.
* **Analyser la rétention** : Suivre la fidélité par cohorte d'embauche.
* **Pilotage stratégique** : Disposer d'un tableau de bord RH exploitable.

---

## 📂 3. Architecture des Données
Le projet repose sur **4 tables principales** (format CSV) :

| Table | Description | Champs Clés |
| :--- | :--- | :--- |
| **employes** | Informations individuelles | `id_employe` (PK), poste, salaire, date_embauche |
| **departements** | Référentiel structurel | `id_departement` (PK), manager, budget |
| **performances** | Évaluations trimestrielles | `score`, objectifs_atteints, date_evaluation |
| **turnover** | Historique des départs | `type_depart`, ancienneté, date_depart |

---

## 🛠 4. Stack Technique & Méthodologie
* **Moteur** : PostgreSQL
* **Environnement** : VS Code
* **Techniques SQL** : Common Table Expressions (CTE), Window Functions (RANK, LEAD/LAG), Agrégations complexes, Joins multiples.

### 🔄 Transformations (Feature Engineering)
Création de colonnes calculées pour enrichir l'analyse :
1.  **Ancienneté** : Durée entre l'embauche et le présent/départ.
2.  **Cohorte d'embauche** : Année d'entrée dans l'entreprise.
3.  **Catégories de performance** :
    * **Faible** : < 60
    * **Moyenne** : 60 - 80
    * **Élevée** : > 80

---

## 📈 5. Analyses & KPIs Produits
*Toutes les analyses sont documentées via des requêtes SQL sans outil de visualisation.*

* **Effectif actuel** global et par département.
* **Turnover** par type (volontaire vs involontaire).
* **Top 10** des employés les plus performants.
* **Moyenne salariale** corrélée à la performance.
* **Rétention par cohorte** pour identifier les baisses d'engagement.

---

## 🧠 6. Insights & Recommandations RH
* **Fidélisation** : Mettre en place des plans de rétention pour les employés à forte ancienneté.
* **Audit** : Analyser les causes de turnover élevé dans certains départements.
* **Processus** : Renforcer le suivi du feedback pour les employés sans évaluation récente.
* **Recrutement** : Adapter l'onboarding pour les cohortes à faible taux de rétention.

---

## 👤 Auteur
**Dieumerci Nkongolo**
*Data Analyst | SQL | Power BI | Excel*
*Formateur Data - +15 000 apprenants formés*

---

> ✅ **Pourquoi ce projet est pertinent ?**
> Ce projet démontre une capacité à transformer des données brutes en décisions business concrètes avec une rigueur technique SQL de niveau avancé.