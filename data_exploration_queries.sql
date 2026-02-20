USE restaurant_db;

---

## -- CHECK DATA TYPES OF TABLE

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'restaurant_data';

---

## -- VIEW ALL TABLES IN DATABASE

SELECT DISTINCT TABLE_CATALOG, TABLE_NAME
FROM INFORMATION_SCHEMA.COLUMNS;

SELECT * FROM INFORMATION_SCHEMA.COLUMNS;

---

## -- VIEW DATA

SELECT * FROM restaurant_data;

---

## -- CHECK FOR DUPLICATE RESTAURANT IDs

SELECT restaurant_id, COUNT(restaurant_id) AS duplicate_count
FROM restaurant_data
GROUP BY restaurant_id
ORDER BY duplicate_count DESC;

---

## -- VIEW COUNTRY LOOKUP TABLE

SELECT * FROM country_lookup;

---

## -- REMOVE INVALID / CORRUPTED ROWS

DELETE FROM restaurant_data
WHERE country_code IN (' Bar',' Grill',' Bakers & More"',' Chowringhee Lane"',' Grill & Bar"',' Chinese');

DELETE FROM restaurant_data
WHERE restaurant_id = '18306543';

---

## -- MERGE COUNTRY NAME USING LOOKUP TABLE

SELECT a.country_code, b.country_name
FROM restaurant_data a
JOIN country_lookup b
ON a.country_code = b.country_code;

ALTER TABLE restaurant_data
ADD country_name VARCHAR(50);

UPDATE restaurant_data
SET country_name = b.country_name
FROM restaurant_data a
JOIN country_lookup b
ON a.country_code = b.country_code;

---

## -- IDENTIFY & FIX MISSPELLED CITY NAMES

SELECT DISTINCT city
FROM restaurant_data
WHERE city LIKE '%?%';

UPDATE restaurant_data
SET city = REPLACE(city,'?','i')
WHERE city LIKE '%?%';

---

## -- COUNT RESTAURANTS PER CITY & COUNTRY

SELECT country_name, city, COUNT(city) AS total_restaurants
FROM restaurant_data
GROUP BY country_name, city
ORDER BY total_restaurants DESC;

---

## -- LOCALITY LEVEL ANALYSIS (INDIA)

SELECT city,
locality,
COUNT(locality) AS locality_count,
SUM(COUNT(locality)) OVER(PARTITION BY city) AS rolling_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY locality, city
ORDER BY locality_count DESC;

---

## -- REMOVE UNUSED COLUMNS

ALTER TABLE restaurant_data DROP COLUMN address;
ALTER TABLE restaurant_data DROP COLUMN locality_verbose;

---

## -- CHECK MISSING OR BLANK CUISINE VALUES

SELECT cuisines, COUNT(cuisines)
FROM restaurant_data
WHERE cuisines IS NULL OR cuisines = ' '
GROUP BY cuisines
ORDER BY COUNT(cuisines) DESC;

SELECT cuisines, COUNT(cuisines)
FROM restaurant_data
GROUP BY cuisines
ORDER BY COUNT(cuisines) DESC;

---

## -- CURRENCY DISTRIBUTION

SELECT currency, COUNT(currency)
FROM restaurant_data
GROUP BY currency
ORDER BY COUNT(currency) DESC;

---

## -- CHECK BOOLEAN FEATURES

SELECT DISTINCT has_table_booking FROM restaurant_data;
SELECT DISTINCT has_online_delivery FROM restaurant_data;
SELECT DISTINCT is_delivering_now FROM restaurant_data;
SELECT DISTINCT switch_to_order_menu FROM restaurant_data;

---

## -- DROP UNUSED FEATURE

ALTER TABLE restaurant_data DROP COLUMN switch_to_order_menu;

---

## -- PRICE RANGE DISTRIBUTION

SELECT DISTINCT price_range
FROM restaurant_data;

---

## -- VOTES COLUMN STATISTICS

ALTER TABLE restaurant_data
ALTER COLUMN votes INT;

SELECT MIN(votes) AS min_votes,
AVG(votes) AS avg_votes,
MAX(votes) AS max_votes
FROM restaurant_data;

---

## -- COST ANALYSIS

ALTER TABLE restaurant_data
ALTER COLUMN average_cost_for_two FLOAT;

SELECT currency,
MIN(average_cost_for_two) AS min_cost,
AVG(average_cost_for_two) AS avg_cost,
MAX(average_cost_for_two) AS max_cost
FROM restaurant_data
GROUP BY currency;

---

## -- RATING ANALYSIS

SELECT MIN(rating),
ROUND(AVG(CAST(rating AS DECIMAL(3,1))),1),
MAX(rating)
FROM restaurant_data;

ALTER TABLE restaurant_data
ALTER COLUMN rating DECIMAL(3,1);

SELECT rating
FROM restaurant_data
WHERE rating >= 4;

---

## -- CREATE RATING CATEGORY COLUMN

ALTER TABLE restaurant_data
ADD rating_category VARCHAR(20);

UPDATE restaurant_data
SET rating_category =
CASE
WHEN rating < 2.5 THEN 'POOR'
WHEN rating < 3.5 THEN 'GOOD'
WHEN rating < 4.5 THEN 'GREAT'
ELSE 'EXCELLENT'
END;

---

## -- VIEW UPDATED TABLE

SELECT * FROM restaurant_data;
