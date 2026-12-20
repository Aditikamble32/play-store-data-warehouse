-- Overall shape

USE bronze;

SELECT COUNT(*)                  AS total_rows,
       COUNT(DISTINCT app_name)  AS distinct_apps
FROM playstore_apps;

-- Duplicates
-- Apps that appear more than once
SELECT app_name, COUNT(*) AS cnt
FROM playstore_apps
GROUP BY app_name
HAVING COUNT(*) > 1
ORDER BY cnt DESC
LIMIT 20;

-- Look at one duplicated app to see how the rows differ
SELECT * FROM playstore_apps
WHERE app_name = 'ROBLOX';


-- NULLs and empty values per column

SELECT
  SUM(app_name       IS NULL OR TRIM(app_name)       = '') AS app_name_missing,
  SUM(category       IS NULL OR TRIM(category)       = '') AS category_missing,
  SUM(rating         IS NULL OR TRIM(rating)         = '') AS rating_missing,
  SUM(reviews        IS NULL OR TRIM(reviews)        = '') AS reviews_missing,
  SUM(app_size       IS NULL OR TRIM(app_size)       = '') AS size_missing,
  SUM(installs       IS NULL OR TRIM(installs)       = '') AS installs_missing,
  SUM(app_type       IS NULL OR TRIM(app_type)       = '') AS type_missing,
  SUM(price          IS NULL OR TRIM(price)          = '') AS price_missing,
  SUM(content_rating IS NULL OR TRIM(content_rating) = '') AS content_rating_missing,
  SUM(genres         IS NULL OR TRIM(genres)         = '') AS genres_missing,
  SUM(last_updated   IS NULL OR TRIM(last_updated)   = '') AS last_updated_missing,
  SUM(current_ver    IS NULL OR TRIM(current_ver)    = '') AS current_ver_missing,
  SUM(android_ver    IS NULL OR TRIM(android_ver)    = '') AS android_ver_missing
FROM playstore_apps;

-- check how missing ratings are stored. They're often the text NaN
SELECT rating, COUNT(*) FROM playstore_apps
WHERE rating NOT REGEXP '^[0-9.]+$' OR rating IS NULL
GROUP BY rating;

-- Distinct values in categorical columns
SELECT category,       COUNT(*) FROM playstore_apps GROUP BY category       ORDER BY 2 DESC;
SELECT app_type,       COUNT(*) FROM playstore_apps GROUP BY app_type;
SELECT content_rating, COUNT(*) FROM playstore_apps GROUP BY content_rating;
SELECT installs,       COUNT(*) FROM playstore_apps GROUP BY installs       ORDER BY 2 DESC;
SELECT android_ver,    COUNT(*) FROM playstore_apps GROUP BY android_ver    ORDER BY 2 DESC;


-- Format problems
-- Price formats
SELECT price, COUNT(*) FROM playstore_apps
GROUP BY price ORDER BY 2 DESC LIMIT 20;

-- Size formats: M, k, "Varies with device"
SELECT app_size, COUNT(*) FROM playstore_apps
GROUP BY app_size ORDER BY 2 DESC LIMIT 20;

-- Sizes that don't end in M or k
SELECT app_size, COUNT(*) FROM playstore_apps
WHERE app_size NOT REGEXP '[0-9]+(\\.[0-9]+)?[Mk]$'
GROUP BY app_size;

-- Reviews that aren't pure digits
SELECT reviews, COUNT(*) FROM playstore_apps
WHERE reviews NOT REGEXP '^[0-9]+$'
GROUP BY reviews;

-- Date samples
SELECT last_updated FROM playstore_apps LIMIT 10;



-- Invalid values
-- Ratings outside 0 to 5 (excluding non-numeric text)
SELECT app_name, rating FROM playstore_apps
WHERE rating REGEXP '^[0-9.]+$' AND CAST(rating AS DECIMAL(5,2)) > 5;

-- Paid apps with price 0, or free apps with a price
SELECT app_type, price, COUNT(*) FROM playstore_apps
GROUP BY app_type, price
HAVING (app_type = 'Free' AND price <> '0')
    OR (app_type = 'Paid' AND price = '0');

-- Leading or trailing spaces in text columns
SELECT COUNT(*) FROM playstore_apps WHERE app_name <> TRIM(app_name);
SELECT COUNT(*) FROM playstore_apps WHERE category <> TRIM(category);