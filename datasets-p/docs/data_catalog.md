# Data Catalog: Gold Layer

The Gold layer is a star schema built as views on top of `silver.playstore_apps`.

## gold.dim_app
| Column | Type | Description |
|---|---|---|
| app_key | BIGINT | Surrogate key (generated with ROW_NUMBER) |
| app_name | VARCHAR | Name of the app on Google Play |
| current_ver | VARCHAR | Current version, NULL if not stated |
| min_android_ver | VARCHAR | Minimum Android version required, NULL if "Varies with device" |

## gold.dim_category
| Column | Type | Description |
|---|---|---|
| category_key | BIGINT | Surrogate key |
| category | VARCHAR | Play Store category (e.g. Game, Tools) |
| category_group | VARCHAR | Broader group from category_mapping.csv (e.g. Games, Productivity & Tools) |

## gold.dim_genre
| Column | Type | Description |
|---|---|---|
| genre_key | BIGINT | Surrogate key |
| primary_genre | VARCHAR | First genre listed for the app |

## gold.dim_content_rating
| Column | Type | Description |
|---|---|---|
| content_rating_key | BIGINT | Surrogate key |
| content_rating | VARCHAR | Target age group (Everyone, Teen, Mature 17+, ...) |

## gold.dim_date
| Column | Type | Description |
|---|---|---|
| date_key | INT | Date as YYYYMMDD |
| full_date | DATE | Calendar date |
| year, quarter, month, month_name, day, day_name | | Date parts |

## gold.fact_app_snapshot (one row per app)
| Column | Type | Description |
|---|---|---|
| app_key | BIGINT | FK to dim_app |
| category_key | BIGINT | FK to dim_category |
| genre_key | BIGINT | FK to dim_genre |
| content_rating_key | BIGINT | FK to dim_content_rating |
| last_updated_key | INT | FK to dim_date (date the app was last updated) |
| app_type | VARCHAR | Free or Paid (derived from price) |
| rating | DECIMAL(3,1) | Average user rating (1-5), NULL if unrated |
| reviews | INT | Number of user reviews |
| size_mb | DECIMAL(10,2) | App size in MB, NULL if "Varies with device" |
| installs | BIGINT | Install bracket lower bound (10,000+ becomes 10000) |
| price | DECIMAL(8,2) | Price in USD, 0 for free apps |