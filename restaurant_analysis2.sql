CREATE TABLE consumers(
consumer_id VARCHAR(20),
city VARCHAR(100),
state VARCHAR(100),
country VARCHAR(100),
latitude NUMERIC,
longitude NUMERIC,
smoker VARCHAR(20),
drink_level VARCHAR(50),
transportation_method VARCHAR(100),
marital_status VARCHAR(50),
children VARCHAR(50),
age INTEGER,
occupation VARCHAR(100),
budget VARCHAR (50)
);  

CREATE TABLE consumer_preferences(
consumer_id VARCHAR(20),
preferred_cuisine VARCHAR(100)
);

CREATE TABLE ratings(
consumer_id VARCHAR(20),
restaurant_id VARCHAR(20),
overall_rating VARCHAR(20),
food_rating VARCHAR(20),
service_rating VARCHAR(20)
);

CREATE TABLE restaurants(
restaurant_id INTEGER,
name VARCHAR (255),
city VARCHAR (100),
state VARCHAR (100),
country VARCHAR (100),
zip_code VARCHAR (20),
latitude NUMERIC,
longitude NUMERIC,
alcohol_service VARCHAR (100),
smoking_allowed VARCHAR (100),
price VARCHAR (50),
franchise VARCHAR (20),
area VARCHAR (100),
parking VARCHAR (100)
);

CREATE TABLE restaurant_cuisines(
restaurant_id INTEGER,
cuisine VARCHAR (100)
);



SELECT 'restaurant' AS table_name,
COUNT (*) FROM restaurants
UNION ALL
SELECT 'restaurant_cuisines',
COUNT (*) FROM restaurant_cuisines
UNION ALL
SELECT 'ratings', COUNT (*) FROM ratings
UNION ALL
SELECT 'consumers',COUNT(*) FROM consumers
UNION ALL
SELECT 'consumer_preferences',
COUNT(*) FROM consumer_preferences;

SELECT * FROM restaurants LIMIT 5;
SELECT * FROM ratings LIMIT 5;
SELECT * FROM consumers LIMIT 5;
SELECT * FROM consumer_preferences LIMIT 5;
SELECT * FROM restaurant_cuisines LIMIT 5;


SELECT 'restaurant' AS table_name,
COUNT (*) FROM restaurants
UNION ALL
SELECT 'restaurant_cuisines',
COUNT (*) FROM restaurant_cuisines
UNION ALL
SELECT 'ratings', COUNT (*) FROM ratings
UNION ALL
SELECT 'consumers',COUNT(*) FROM consumers
UNION ALL
SELECT 'consumer_preferences',
COUNT(*) FROM consumer_preferences;

SELECT * FROM restaurants LIMIT 5;
SELECT * FROM ratings LIMIT 5;
SELECT * FROM consumers LIMIT 5;
SELECT * FROM consumer_preferences LIMIT 5;
SELECT * FROM restaurant_cuisines LIMIT 5;


SELECT COUNT(*) FROM consumers;
SELECT COUNT (*) FROM restaurants;
SELECT COUNT (*) FROM ratings;
SELECT COUNT (*) FROM restaurant_cuisines;
SELECT COUNT (*) FROM consumer_preferences; 

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'consumers';

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'consumer_preferences'; 

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'ratings';

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'restaurants';

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'restaurant_cuisines';


SELECT DISTINCT consumer_id
FROM consumers
LIMIT 5;


SELECT DISTINCT consumer_id
FROM ratings
LIMIT 5;


SELECT DISTINCT restaurant_id
FROM restaurants
LIMIT 5;


SELECT DISTINCT restaurant_id
FROM ratings
LIMIT 5;


SELECT consumer_id, COUNT(*)
FROM consumers
GROUP BY consumer_id
HAVING COUNT(*) > 1;

SELECT restaurant_id, COUNT(*)
FROM restaurants
GROUP BY restaurant_id
HAVING COUNT(*) > 1;



SELECT consumer_id, restaurant_id,
COUNT(*)
FROM ratings
GROUP BY consumer_id, restaurant_id
HAVING COUNT(*) > 1;

SELECT DISTINCT overall_rating
FROM ratings
ORDER BY overall_rating;

SELECT DISTINCT food_rating
FROM ratings
ORDER BY food_rating;

SELECT DISTINCT service_rating
FROM ratings
ORDER BY service_rating;

SELECT 
 r.name AS restaurant_name,
 ROUND(AVG(CAST(rt.overall_rating AS INTEGER)), 2) AS average_rating,
  COUNT(*) AS total_reviews
  FROM ratings rt
  JOIN restaurants r
  ON rt.restaurant_id = r.restaurant_id
  GROUP BY r.name 
  HAVING COUNT(*) >= 5
  ORDER BY average_rating DESC,
  total_reviews DESC;

  
SELECT 
 rc.cuisine,
 
 ROUND(AVG(CAST(rt.overall_rating AS INTEGER)), 2) AS average_rating,
  COUNT(*) AS total_reviews
  FROM ratings rt
  JOIN restaurant_cuisines rc
  ON rt.restaurant_id = rc.restaurant_id
  GROUP BY rc.cuisine 
  HAVING COUNT(*) >= 5
  ORDER BY average_rating DESC,
  total_reviews DESC;

  SELECT 
 cp.preferred_cuisine,
 ROUND(AVG(CAST(rt.overall_rating AS INTEGER)), 2) AS average_rating,
  COUNT(*) AS total_ratings
  FROM consumer_preferences cp
  JOIN ratings rt
  ON cp.consumer_id = rt.consumer_id
  GROUP BY cp.preferred_cuisine
  HAVING COUNT(*) >= 5
  ORDER BY average_rating DESC,
  total_ratings DESC;


  SELECT 
CASE 
WHEN age < 20 THEN 'Under 20'
WHEN age BETWEEN 20 AND 29 THEN '20-29'
WHEN age BETWEEN 30 AND 39 THEN '30-39'
 ELSE '40+'
 END AS age_group,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY age_group
 ORDER BY consumer_count DESC;

SELECT 
 occupation,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY occupation
 ORDER BY consumer_count DESC;

 SELECT 
 budget,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY budget
 ORDER BY consumer_count DESC;

 SELECT 
 marital_status,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY marital_status
 ORDER BY consumer_count DESC;

 SELECT 
 smoker,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY smoker
 ORDER BY consumer_count DESC;

SELECT 
 transportation_method,
 COUNT(*) AS consumer_count
 FROM consumers
 GROUP BY transportation_method
 ORDER BY consumer_count DESC;

 UPDATE consumers 
 SET budget = 'Unknown'
 WHERE budget is NULL;

  UPDATE consumers 
 SET transportation_method = 'Unknown'
 WHERE transportation_method is NULL;

  UPDATE consumers 
 SET occupation = 'Unknown'
 WHERE occupation is NULL;

 UPDATE consumers 
 SET marital_status = 'Unknown'
 WHERE marital_status is NULL;

 UPDATE consumers 
 SET smoker = 'Unknown'
 WHERE smoker is NULL;


 SELECT 
  preferred_cuisine,
 COUNT(*) AS demand_count 
FROM consumer_preferences
GROUP BY preferred_cuisine
ORDER BY demand_count DESC;

SELECT 
cuisine,
COUNT(*) AS supply_count
FROM restaurant_cuisines
GROUP BY cuisine
ORDER BY supply_count DESC;

WITH demand AS ( 
   SELECT 
      preferred_cuisine AS cuisine,
    COUNT(*) AS demand_count 
  FROM consumer_preferences
  GROUP BY preferred_cuisine
), 

supply AS (
    SELECT 
  cuisine,
   COUNT(*) AS supply_count
  FROM restaurant_cuisines
  GROUP BY cuisine
)

  SELECT 
  COALESCE(d.cuisine, s.cuisine)
  AS cuisine,
  COALESCE(d.demand_COUNT, 0) AS demand_count, 
  COALESCE(s.supply_count, 0) AS supply_count,
  COALESCE(d.demand_count, 0) -  COALESCE(s.supply_count, 0) AS gap 
  FROM demand d
  FULL OUTER JOIN supply s 
   ON LOWER(d.cuisine) = 
   LOWER(s.cuisine)
  ORDER BY gap DESC;




