# Olist Marketplace

Ce projet universitaire de Business Intelligence utilise les données de la place de marché brésilienne Olist. Il étudie la performance commerciale à partir des articles commandés, la performance logistique à partir des délais et du respect des dates de livraison, et la satisfaction client à partir des notes des avis.

Les transformations sont écrites en SQL avec dbt Core et l’adaptateur `dbt-postgres`. PostgreSQL stocke les données et exécute les requêtes. YAML sert à déclarer les sources, les descriptions et les tests.

Le [jeu de données Olist sur Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) est publié sous licence [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).

## Architecture dbt

- **Staging** (`models/staging`) contient 7 modèles qui sélectionnent et typent les colonnes utiles des tables brutes.
- **Intermediate** (`models/intermediate`) contient 3 modèles qui enrichissent les articles, les commandes et les avis, et calculent les indicateurs de livraison.
- **Marts** (`models/example/marts`) contient 5 dimensions (`dim_client`, `dim_produit`, `dim_vendeur`, `dim_date`, `dim_order`) et 3 tables de faits. `fact_vente` contient une ligne par article commandé, hors commandes annulées ou indisponibles. `fact_livraison` contient une ligne par commande. `fact_avis` conserve chaque ligne d’avis avec une note renseignée.

## Installation et reproduction

Depuis le dossier contenant `dbt_project.yml`, activez l’environnement virtuel existant. Dans cette arborescence, sous PowerShell, il se trouve dans le dossier parent.

```powershell
& ../.venv/Scripts/Activate.ps1
```

Pour une nouvelle installation, créez et activez un environnement virtuel Python, puis installez les versions utilisées dans le projet.

```console
python -m pip install dbt-core==1.12.6 dbt-postgres==1.11.0
```

### Chargement des données brutes

Téléchargez et décompressez les CSV depuis Kaggle. Dans la base PostgreSQL, créez le schéma `raw` avec `CREATE SCHEMA IF NOT EXISTS raw;`. Créez les tables ci-dessous en reprenant les colonnes et l’ordre de chaque en-tête CSV, puis importez les fichiers avec l’outil d’import PostgreSQL de votre choix, en activant l’option d’en-tête. Utilisez des types compatibles avec les modèles SQL, notamment des entiers pour `order_item_id` et `review_score`, et importez les champs vides comme valeurs NULL.

| Fichier CSV | Table PostgreSQL |
| --- | --- |
| `olist_customers_dataset.csv` | `raw.customers` |
| `olist_order_items_dataset.csv` | `raw.order_items` |
| `olist_order_reviews_dataset.csv` | `raw.order_reviews` |
| `olist_orders_dataset.csv` | `raw.orders` |
| `product_category_name_translation.csv` | `raw.product_category_name_translation` |
| `olist_products_dataset.csv` | `raw.products` |
| `olist_sellers_dataset.csv` | `raw.sellers` |

### Connexion PostgreSQL

Configurez le profil `Olist_marketplace_dbt` dans `~/.dbt/profiles.yml`. Dans la cible choisie, renseignez le type `postgres`, puis les paramètres `host`, `port`, `dbname`, `user`, `password`, `schema` et `threads`. Utilisez un schéma cible distinct de `raw`. Pour le mot de passe, le profil peut lire la variable d’environnement `DBT_POSTGRES_PASSWORD` via `{{ env_var('DBT_POSTGRES_PASSWORD') }}`. [Configuration du profil PostgreSQL dans dbt](https://docs.getdbt.com/docs/local/connect-data-platform/postgres-setup)

### Commandes dbt

```console
dbt debug
dbt parse
dbt run
dbt test
dbt docs generate
```

Exécutez `dbt run` lors de la première installation pour créer les modèles. S’ils sont déjà disponibles, passez directement de `dbt parse` à `dbt test`.
