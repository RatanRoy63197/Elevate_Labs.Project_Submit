DROP TABLE IF EXISTS airbnb;

CREATE TABLE airbnb(
listing_id INT,
name TEXT,
host_id INT,
host_since DATE,
host_location TEXT,
host_response_time TEXT,
host_response_rate DECIMAL,
host_acceptance_rate DECIMAL,
host_is_superhost TEXT,
host_total_listings_count INT,
host_has_profile_pic TEXT,
host_identity_verified TEXT,
neighbourhood TEXT,
district TEXT,
city TEXT,
latitude DECIMAL,
longitude DECIMAL,
property_type TEXT,
room_type TEXT,
accommodates INT,
bedrooms INT,
amenities TEXT,
price INT,
minimum_nights INT,
maximum_nights INT,
review_scores_rating INT,
review_scores_accuracy INT,
review_scores_cleanliness INT,
review_scores_checkin INT,
review_scores_communication INT,
review_scores_location INT,
review_scores_value INT,
instant_bookable TEXT
);

SELECT * FROM airbnb
LIMIT 10;

--REPLACE NULL VALUE
UPDATE airbnb
SET host_response_time = 'Not Available'
WHERE host_response_time IS NULL;

UPDATE airbnb
SET host_response_rate = 0
WHERE host_response_rate IS NULL;

UPDATE airbnb
SET host_acceptance_rate = 0
WHERE host_acceptance_rate IS NULL;

UPDATE airbnb
SET host_is_superhost = 'Not Available'
WHERE host_is_superhost IS NULL;

UPDATE airbnb
SET host_is_superhost = 'Full Time'
WHERE host_is_superhost = 'f';

UPDATE airbnb
SET host_is_superhost = 'Trust'
WHERE host_is_superhost = 't';

UPDATE airbnb
SET host_total_listings_count = 0
WHERE host_total_listings_count IS NULL;

UPDATE airbnb
SET host_has_profile_pic = 'Not Available'
WHERE host_has_profile_pic IS NULL;

UPDATE airbnb
SET host_has_profile_pic = 'Full Time'
WHERE host_has_profile_pic = 'f';

UPDATE airbnb
SET host_has_profile_pic = 'Trust'
WHERE host_has_profile_pic = 't';

UPDATE airbnb
SET host_identity_verified = 'Not Available'
WHERE host_identity_verified IS NULL;

UPDATE airbnb
SET host_identity_verified = 'Full Time'
WHERE host_identity_verified = 'f';

UPDATE airbnb
SET host_identity_verified = 'Trust'
WHERE host_identity_verified  = 't';

UPDATE airbnb
SET district = 'Not Available'
WHERE district IS NULL;

UPDATE airbnb
SET bedrooms = 0
WHERE bedrooms IS NULL;

UPDATE airbnb
SET review_scores_rating = 0
WHERE review_scores_rating IS NULL;

UPDATE airbnb
SET review_scores_accuracy = 0
WHERE review_scores_accuracy IS NULL;

UPDATE airbnb
SET review_scores_cleanliness = 0
WHERE review_scores_cleanliness IS NULL;

UPDATE airbnb
SET review_scores_checkin = 0
WHERE review_scores_checkin IS NULL;

UPDATE airbnb
SET review_scores_communication = 0
WHERE review_scores_communication IS NULL;

UPDATE airbnb
SET review_scores_location = 0
WHERE review_scores_location IS NULL;

UPDATE airbnb
SET review_scores_value = 0
WHERE review_scores_value IS NULL;

UPDATE airbnb
SET instant_bookable = 'Not Available'
WHERE instant_bookable IS NULL;

UPDATE airbnb
SET instant_bookable = 'Full Time'
WHERE instant_bookable = 'f';

UPDATE airbnb
SET instant_bookable = 'Trust'
WHERE instant_bookable = 't';

SELECT * FROM airbnb
LIMIT 10;

-- NEW MONTH COLUMN CREATE
ALTER TABLE airbnb
ADD COLUMN month_name VARCHAR(20);

UPDATE airbnb
SET month_name = TO_CHAR(host_since, 'Month');

-- Replace Null Value
UPDATE airbnb
SET month_name = 'Not Available'
WHERE month_name IS NULL;

-- NEW WEEKDAY COLUMN CREATE
ALTER TABLE airbnb
ADD COLUMN weekday VARCHAR(20);

UPDATE airbnb
SET weekday = TO_CHAR(host_since, 'Day');

-- Replace Null Value
UPDATE airbnb
SET weekday = 'Not Available'
WHERE weekday IS NULL;

SELECT * FROM airbnb
LIMIT 10;

--Average Price by Room Type
SELECT room_type,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
GROUP BY room_type
ORDER BY avg_price DESC;

--Top Property Types
SELECT property_type,
       COUNT(*) AS total_listings
FROM airbnb
GROUP BY property_type
ORDER BY total_listings DESC
LIMIT 10;

--Room Type Distribution
SELECT room_type,
       COUNT(*) AS listings_count
FROM airbnb
GROUP BY room_type
ORDER BY listings_count DESC;

--Top 10 Expensive Neighbourhoods
SELECT neighbourhood,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
GROUP BY neighbourhood
ORDER BY avg_price DESC
LIMIT 10;

--Room Type vs Price
SELECT room_type,
       MIN(price) AS min_price,
       MAX(price) AS max_price,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
GROUP BY room_type;

--Superhost vs Price Comparison
SELECT host_is_superhost,
       ROUND(AVG(price),2) AS avg_price,
       COUNT(*) AS listings
FROM airbnb
GROUP BY host_is_superhost;

--Review Rating vs Price
SELECT review_scores_rating,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
WHERE review_scores_rating IS NOT NULL
GROUP BY review_scores_rating
ORDER BY review_scores_rating DESC;

--Price Distribution
SELECT
    CASE
        WHEN price < 50 THEN 'Low'
        WHEN price BETWEEN 50 AND 150 THEN 'Medium'
        WHEN price BETWEEN 151 AND 300 THEN 'High'
        ELSE 'Luxury'
    END AS price_category,
    COUNT(*) AS listings
FROM airbnb
GROUP BY price_category
ORDER BY listings DESC;

--Price Comparison by Room Type
SELECT room_type,
       ROUND(AVG(price),2) AS avg_price,
       ROUND(STDDEV(price),2) AS price_variation
FROM airbnb
GROUP BY room_type;

--Top Cities by Number of Listings
SELECT city,
       COUNT(*) AS total_listings
FROM airbnb
GROUP BY city
ORDER BY total_listings DESC
LIMIT 10;

--Average Price by City & Room Type
SELECT city,
       room_type,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
GROUP BY city, room_type
ORDER BY city;

--Listing Share by City
SELECT city,
       COUNT(*) AS listings,
       ROUND(
           COUNT(*) * 100.0 /
           SUM(COUNT(*)) OVER(),2
       ) AS listing_percentage
FROM airbnb
GROUP BY city
ORDER BY listing_percentage DESC;

--Average Price by City
SELECT city,
       ROUND(AVG(price),2) AS avg_price
FROM airbnb
GROUP BY city
ORDER BY avg_price DESC;

--Host Joining Trend by Month
SELECT DATE_TRUNC('month', host_since) AS join_month,
       COUNT(*) AS hosts_joined
FROM airbnb
GROUP BY join_month
ORDER BY join_month;

--Hosts Joined by Month Name
SELECT TO_CHAR(host_since, 'Month') AS month,
       COUNT(*) AS hosts_joined
FROM airbnb
GROUP BY month
ORDER BY hosts_joined DESC;

--Hosts Joined by Weekday
SELECT TO_CHAR(host_since, 'Day') AS weekday,
       COUNT(*) AS hosts_joined
FROM airbnb
GROUP BY TO_CHAR(host_since, 'Day')
ORDER BY hosts_joined DESC;

--Host Joining Share by Weekday
SELECT
    TO_CHAR(host_since, 'Day') AS weekday,
    COUNT(*) AS hosts,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),2
    ) AS percentage_share
FROM airbnb
GROUP BY TO_CHAR(host_since, 'Day')
ORDER BY percentage_share DESC;
