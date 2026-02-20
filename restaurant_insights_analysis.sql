-- =====================================================
-- RESTAURANT INSIGHTS ENGINE
-- ADVANCED ANALYSIS QUERIES
-- Author: Srishti Raj
-- Purpose: Business insights & market analysis
-- =====================================================

USE restaurant_db;

---

## -- VIEW DATA

SELECT * FROM restaurant_data;

---

## -- ROLLING COUNT OF RESTAURANTS IN INDIAN CITIES

SELECT country_name,
city,
locality,
COUNT(locality) AS total_restaurants,
SUM(COUNT(locality)) OVER(PARTITION BY city ORDER BY locality DESC) AS rolling_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY country_name, city, locality;

---

## -- PERCENTAGE OF RESTAURANTS BY COUNTRY

CREATE OR ALTER VIEW total_restaurants_view AS
SELECT country_name,
COUNT(restaurant_id) OVER() AS total_restaurants
FROM restaurant_data;

SELECT * FROM total_restaurants_view;

WITH country_counts AS (
SELECT country_name,
COUNT(restaurant_id) AS rest_count
FROM restaurant_data
GROUP BY country_name
)
SELECT a.country_name,
a.rest_count,
ROUND(CAST(a.rest_count AS DECIMAL) / CAST(b.total_restaurants AS DECIMAL) * 100, 2) AS percentage_share
FROM country_counts a
JOIN total_restaurants_view b
ON a.country_name = b.country_name
ORDER BY percentage_share DESC;

---

## -- ONLINE DELIVERY AVAILABILITY BY COUNTRY

CREATE OR ALTER VIEW country_restaurants AS
SELECT country_name,
COUNT(restaurant_id) AS rest_count
FROM restaurant_data
GROUP BY country_name;

SELECT * FROM country_restaurants ORDER BY rest_count DESC;

SELECT a.country_name,
COUNT(a.restaurant_id) AS total_restaurants,
ROUND(COUNT(a.restaurant_id) * 100.0 / b.rest_count, 2) AS delivery_percentage
FROM restaurant_data a
JOIN country_restaurants b
ON a.country_name = b.country_name
WHERE has_online_delivery = 'Yes'
GROUP BY a.country_name, b.rest_count
ORDER BY delivery_percentage DESC;

---

## -- CITY & LOCALITY WITH MAX RESTAURANTS IN INDIA

WITH locality_counts AS (
SELECT city,
locality,
COUNT(restaurant_id) AS rest_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY city, locality
)
SELECT locality, rest_count
FROM locality_counts
WHERE rest_count = (SELECT MAX(rest_count) FROM locality_counts);

---

## -- CUISINES AVAILABLE IN MOST DENSE LOCALITY

WITH locality_counts AS (
SELECT city, locality, COUNT(restaurant_id) AS rest_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY city, locality
),
top_locality AS (
SELECT locality
FROM locality_counts
WHERE rest_count = (SELECT MAX(rest_count) FROM locality_counts)
)
SELECT t.locality, r.cuisines
FROM restaurant_data r
JOIN top_locality t
ON r.locality = t.locality;

---

## -- MOST POPULAR CUISINES IN TOP LOCALITY

CREATE OR ALTER VIEW cuisines_split AS
SELECT country_name,
city,
locality,
value AS cuisine
FROM restaurant_data
CROSS APPLY STRING_SPLIT(cuisines, ',');

WITH locality_counts AS (
SELECT city, locality, COUNT(restaurant_id) AS rest_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY city, locality
),
top_locality AS (
SELECT locality
FROM locality_counts
WHERE rest_count = (SELECT MAX(rest_count) FROM locality_counts)
)
SELECT cuisine, COUNT(*) AS popularity
FROM cuisines_split cs
JOIN top_locality tl
ON cs.locality = tl.locality
GROUP BY cuisine
ORDER BY popularity DESC;

---

## -- LOCALITIES WITH LOWEST RESTAURANT PRESENCE

WITH locality_counts AS (
SELECT city, locality, COUNT(restaurant_id) AS rest_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY city, locality
)
SELECT *
FROM locality_counts
WHERE rest_count = (SELECT MIN(rest_count) FROM locality_counts)
ORDER BY city;

---

## -- TABLE BOOKING AVAILABILITY IN TOP LOCALITY

WITH locality_counts AS (
SELECT city, locality, COUNT(restaurant_id) AS rest_count
FROM restaurant_data
WHERE country_name = 'India'
GROUP BY city, locality
),
top_locality AS (
SELECT locality
FROM locality_counts
WHERE rest_count = (SELECT MAX(rest_count) FROM locality_counts)
)
SELECT locality,
COUNT(*) AS table_booking_available
FROM restaurant_data
WHERE has_table_booking = 'Yes'
AND locality IN (SELECT locality FROM top_locality)
GROUP BY locality;

---

## -- RATING IMPACT: TABLE BOOKING VS NO BOOKING (Connaught Place)

SELECT 'With Table Booking' AS category,
COUNT(*) AS total_restaurants,
ROUND(AVG(rating),2) AS avg_rating
FROM restaurant_data
WHERE has_table_booking = 'Yes'
AND locality = 'Connaught Place'

UNION

SELECT 'Without Table Booking',
COUNT(*),
ROUND(AVG(rating),2)
FROM restaurant_data
WHERE has_table_booking = 'No'
AND locality = 'Connaught Place';

---

## -- AVERAGE RATING BY LOCATION

SELECT country_name,
city,
locality,
COUNT(restaurant_id) AS total_restaurants,
ROUND(AVG(rating),2) AS avg_rating
FROM restaurant_data
GROUP BY country_name, city, locality
ORDER BY avg_rating DESC;

---

## -- BEST MODERATE-COST RESTAURANTS (INDIA)

SELECT *
FROM restaurant_data
WHERE country_name = 'India'
AND has_table_booking = 'Yes'
AND has_online_delivery = 'Yes'
AND price_range <= 3
AND votes > 1000
AND average_cost_for_two < 1000
AND rating > 4
AND cuisines LIKE '%Indian%';

---

## -- HIGH RATED RESTAURANTS WITH TABLE BOOKING BY PRICE RANGE

SELECT price_range,
COUNT(*) AS restaurants
FROM restaurant_data
WHERE rating >= 4.5
AND has_table_booking = 'Yes'
GROUP BY price_range;
