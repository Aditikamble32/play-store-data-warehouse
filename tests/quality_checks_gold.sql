-- Fact rows must equal Silver rows
SELECT
  (SELECT COUNT(*) FROM silver.playstore_apps)  AS silver_rows,
  (SELECT COUNT(*) FROM gold.fact_app_snapshot) AS fact_rows;

-- Orphan keys in the fact (a failed join gives NULL)
SELECT * FROM gold.fact_app_snapshot
WHERE app_key IS NULL OR category_key IS NULL OR genre_key IS NULL
   OR content_rating_key IS NULL OR last_updated_key IS NULL;

-- Duplicate surrogate keys
SELECT app_key, COUNT(*) FROM gold.dim_app GROUP BY app_key HAVING COUNT(*) > 1;

-- Fact rows with no matching date
SELECT f.* FROM gold.fact_app_snapshot f
LEFT JOIN gold.dim_date d ON d.date_key = f.last_updated_key
WHERE d.date_key IS NULL;