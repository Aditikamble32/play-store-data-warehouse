
# Google Play Store Data Warehouse

A MySQL data warehouse built with the Medallion architecture (Bronze, Silver, Gold),
with SQL analytics on app ratings, installs, pricing and categories.

## Architecture
![Architecture](docs\Data Warehouse Architecture.drawio)

## Tools
MySQL 8, MySQL Workbench, draw.io, GitHub

## Data sources
- googleplaystore.csv: ~10.8k apps (Kaggle: lava18/google-play-store-apps)
- category_mapping.csv: category groups, created by me for integration

## Layers
- **Bronze:** raw data as text, loaded with LOAD DATA, full load
- **Silver:** cleansed and typed table, built by stored procedure `load_silver()`
- **Gold:** star schema views (1 fact, 5 dimensions)

## How to run
1. Run `scripts/init_database.sql`
2. Run `scripts/bronze/ddl_bronze.sql`
3. Enable local loading: `SET GLOBAL local_infile = 1;` and connect with `mysql --local-infile=1`
4. Run `scripts/bronze/load_bronze.sql`
5. Run `scripts/silver/ddl_silver.sql`, then `proc_load_silver.sql`, then `CALL silver.load_silver();`
6. Run `scripts/gold/ddl_gold.sql`
7. Run `tests/` to check quality
8. Run `scripts/analytics/reports.sql`

## Data quality
Quality checks for Silver and Gold are in `tests/`. Known limits:
- Many apps have no rating, so averages only cover rated apps
- Installs are lower bounds (10,000+ means at least 10,000)
- Data is a single snapshot from 2018, so no trend per app

## Key findings
(Write 1-2 sentences per question, based on YOUR results)

## Author
Your name, LinkedIn, GitHub






1.2 Naming conventions

Decide these now so everything stays consistent:

Use snake_case for all tables and columns, in lowercase
Bronze and Silver tables keep the source name: playstore_apps
Gold tables get a prefix: dim_ for dimensions, fact_ for facts
Surrogate keys end in _key (for example app_key)
Technical columns start with dwh_ (for example dwh_create_date)
