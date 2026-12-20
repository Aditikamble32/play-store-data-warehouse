USE bronze;

DROP TABLE IF EXISTS playstore_apps;

CREATE TABLE playstore_apps (
    app_name        VARCHAR(500),
    category        VARCHAR(100),
    rating          VARCHAR(20),
    reviews         VARCHAR(50),
    app_size        VARCHAR(50),
    installs        VARCHAR(50),
    app_type        VARCHAR(20),
    price           VARCHAR(20),
    content_rating  VARCHAR(50),
    genres          VARCHAR(200),
    last_updated    VARCHAR(50),
    current_ver     VARCHAR(100),
    android_ver     VARCHAR(100),
    load_dts        DATETIME
);

-- Enable local file loading
SET GLOBAL local_infile = 1;

-- edit your connection → Advanced tab → in the "Others" box add OPT_LOCAL_INFILE=1 → save and reconnect. Check it with:
SHOW VARIABLES LIKE 'local_infile';   -- should be ON