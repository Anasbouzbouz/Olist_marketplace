{% docs __overview__ %}

# Olist Marketplace — Business Intelligence

## Présentation du projet

Ce projet a pour objectif de concevoir une solution décisionnelle
permettant d'analyser les performances de la marketplace brésilienne
Olist à travers trois axes principaux :

- Performance commerciale
- Performance logistique
- Satisfaction et fidélisation des clients

## Problématique métier

Comment évaluer et améliorer la performance globale d'une marketplace
e-commerce à travers l'analyse des ventes, des délais de livraison
et de la satisfaction client ?

## Architecture technique

| Technologie | Rôle |
|---|---|
| PostgreSQL | Entrepôt de données |
| dbt-core | Transformation et modélisation |
| Power BI | Visualisation et analyse |
| GitHub | Gestion des versions |

## Organisation des modèles dbt

### Staging

Nettoyage, typage et standardisation des données brutes.

### Intermediate

Application des règles métier et préparation des données.

### Marts

Construction des tables de faits et des dimensions destinées
à l'analyse décisionnelle.

## Modèle dimensionnel

### Tables de faits

- **fact_vente** : analyse des ventes.
- **fact_livraison** : analyse des délais et des retards.
- **fact_avis** : analyse de la satisfaction client.

### Dimensions

- dim_client
- dim_produit
- dim_vendeur
- dim_date
- dim_order

## Qualité des données

- 7 sources de données
- 18 modèles SQL
- 37 tests dbt réussis
- 140 colonnes documentées

## Source des données

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Équipe du projet

- Anas BOUZBOUZ
- Amine AIT SALEH

**Encadré par :** Pr. Jihad ZAHIR

**Formation :** Master Intelligence Artificielle  
**Module :** Business Intelligence  
**Établissement :** Faculté des Sciences Semlalia – Marrakech

{% enddocs %}