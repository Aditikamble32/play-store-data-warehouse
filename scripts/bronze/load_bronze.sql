USE bronze;

TRUNCATE TABLE playstore_apps;

LOAD DATA LOCAL INFILE 'D:/SQL FILES/DATA WAREHOUSE PROJECT-PlayStore/datasets/googleplaystore.csv'
INTO TABLE playstore_apps
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(app_name, category, rating, reviews, app_size, installs, app_type,
 price, content_rating, genres, last_updated, current_ver, android_ver)
SET load_dts = NOW();

SHOW VARIABLES LIKE 'local_infile';