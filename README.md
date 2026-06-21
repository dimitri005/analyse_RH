# Analyse RH — Decision Support SQL (PostgreSQL)

Projet d'analyse de données RH complet sous PostgreSQL. Couvre le cycle de vie employé — recrutement, performance trimestrielle, ancienneté, turnover — via un schéma relationnel normalisé et une bibliothèque de requêtes analytiques métier.

## Contexte métier

Les équipes RH ont besoin de piloter leurs effectifs avec des indicateurs précis : qui performe, qui part, quels départements recrutent, où se concentre le turnover. Ce projet traduit ces besoins en un modèle de données structuré et des requêtes SQL directement exploitables pour la prise de décision.

## Schéma de données

4 tables relationnelles normalisées :

| Table         | Description                                              |
|---------------|----------------------------------------------------------|
| `departement` | Unités organisationnelles avec manager et budget         |
| `employe`     | Effectif complet — poste, salaire, date embauche/départ  |
| `performance` | Évaluations trimestrielles avec score et objectifs       |
| `turnover`    | Historique des départs — type (volontaire/involontaire)  |

## Analyses implémentées

### Effectifs & Recrutement
- Comptage des employés actifs (sans date de départ)
- Départements qui recrutent le plus
- Distribution des postes par tranche d'ancienneté (0-2 ans / 2-5 ans / 5+)

### Turnover & Rétention
- Départs sur les 12 derniers mois
- Départements avec le taux de turnover le plus élevé
- Proportion départs volontaires vs involontaires (avec `OVER()`)
- Rétention moyenne par cohorte d'embauche

### Performance
- Top 10 employés sur score moyen global
- Top 10 employés sur minimum 3 trimestres d'évaluation
- Employés sous-performants (score < 60) avec leur département
- Classement des départements par score trimestriel moyen
- Segmentation des employés par catégorie de performance

### Rémunération & Ancienneté
- Salaire moyen par département (trié DESC)
- Employés avec plus de 5 ans d'ancienneté

### KPI consolidé
- Tableau de bord par cohorte et département : effectif, salaire moyen, score moyen, ancienneté — via `JOIN` sur VIEW `score_moyen`

### Alertes RH
- Employés actifs sans feedback sur l'année en cours (`LEFT JOIN` + `EXTRACT`)

## Structure du projet

```
analyse_RH/
├── data/
│   ├── departements.csv      # Données départements
│   ├── employes.csv          # Données employés
│   ├── performances.csv      # Évaluations trimestrielles
│   └── turnover.csv          # Historique des départs
└── main/
    ├── creation_table.sql    # DDL — création du schéma
    ├── enrigissement_data.sql # Import des données CSV
    └── analyse.sql           # Requêtes analytiques métier
```

## Lancement

```sql
-- 1. Créer les tables
\i main/creation_table.sql

-- 2. Importer les données
\i main/enrigissement_data.sql

-- 3. Lancer les analyses
\i main/analyse.sql
```

## Stack technique

- **Base de données** : PostgreSQL 17
- **Client** : psql / VS Code (SQLTools extension)
- **Format données** : CSV (import via `COPY`)
- **Concepts SQL** : JOIN, GROUP BY, HAVING, CTE, Window Functions (`OVER`), Views, CASE WHEN, EXTRACT

## Auteur

**Jimmy Kenmo** — Data Science & Business Intelligence  
Université de Dschang — Licence Professionnelle SIAD  
[Portfolio](https://portfolio-data-kenmo.netlify.app)
