-- 1. Find the app with an ID of 1880
SELECT *
FROM analytics
WHERE id = 1880;

-- 2. ID and app name for all apps last updated on August 01, 2018
SELECT id, app_name
FROM analytics
WHERE last_updated = '2018-08-01';

-- 3. Count the number of apps in each category
SELECT category, COUNT(*) AS app_count
FROM analytics
GROUP BY category;

-- 4. Top 5 most-reviewed apps and their review counts
SELECT app_name, reviews
FROM analytics
ORDER BY reviews DESC
LIMIT 5;

-- 5. App with the most reviews among apps rated >= 4.8
SELECT app_name, reviews
FROM analytics
WHERE rating >= 4.8
ORDER BY reviews DESC
LIMIT 1;

-- 6. Average rating for each category, highest to lowest
SELECT category, AVG(rating) AS avg_rating
FROM analytics
GROUP BY category
ORDER BY avg_rating DESC;

-- 7. Name, price, rating of the most expensive app rated less than 3
SELECT app_name, price, rating
FROM analytics
WHERE rating < 3
ORDER BY price DESC
LIMIT 1;

-- 8. Apps with min_installs <= 50 that have a rating, highest rated first
SELECT *
FROM analytics
WHERE min_installs <= 50
  AND rating IS NOT NULL
ORDER BY rating DESC;

-- 9. Names of apps rated less than 3 with at least 10000 reviews
SELECT app_name
FROM analytics
WHERE rating < 3
  AND reviews >= 10000;

-- 10. Top 10 most-reviewed apps costing between 10 cents and a dollar
SELECT app_name, reviews
FROM analytics
WHERE price BETWEEN 0.10 AND 1.00
ORDER BY reviews DESC
LIMIT 10;

-- 11. The most out of date app (oldest last_updated) - using subquery
SELECT *
FROM analytics
WHERE last_updated = (SELECT MIN(last_updated) FROM analytics);

-- 12. The most expensive app - using subquery
SELECT *
FROM analytics
WHERE price = (SELECT MAX(price) FROM analytics);

-- 13. Count all reviews in the Google Play Store
SELECT SUM(reviews) AS total_reviews
FROM analytics;

-- 14. Categories with more than 300 apps
SELECT category, COUNT(*) AS app_count
FROM analytics
GROUP BY category
HAVING COUNT(*) > 300;

-- 15. App with highest proportion of min_installs to reviews,
--     among apps installed at least 100,000 times
SELECT app_name, reviews, min_installs,
       (min_installs::float / reviews) AS proportion
FROM analytics
WHERE min_installs >= 100000
  AND reviews > 0
ORDER BY proportion DESC
LIMIT 1;

-- ============================================
-- Further Study: Bonus Queries
-- ============================================

SELECT DISTINCT ON (category) category, app_name, rating
FROM analytics
WHERE min_installs >= 50000
ORDER BY category, rating DESC;

-- FS2. All apps with a name similar to "facebook"
SELECT *
FROM analytics
WHERE app_name ILIKE '%facebook%';

-- FS3. All apps that have more than 1 genre
-- array_length on dimension 1 tells how many elements are in the array
SELECT *
FROM analytics
WHERE array_length(genres, 1) > 1;

-- FS4. All apps that have education as one of their genres
-- The @> "contains" operator checks if the array includes 'Education'
SELECT *
FROM analytics
WHERE genres @> '{"Education"}';