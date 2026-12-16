--Analysis
--Answering quetions

--1. Which cities have the highest number of listings?
SELECT
	city,
	COUNT(listing_id) AS number_of_listings
FROM 
	listings
GROUP BY
	city
ORDER BY 
	COUNT(listing_id) DESC;

--2. How are listings distributed across room types?
SELECT 
	room_type
FROM 
	listings
GROUP BY
	room_type;

--3. Which property types are most common?
SELECT
	property_type,
	COUNT(*) AS total_listings
FROM 
	listings
GROUP BY
	property_type
ORDER BY 
	COUNT(listings) DESC
Limit 3;

--4. How do advertised prices vary across cities, within each local currency?
SELECT
	city,
	COUNT(listings) AS total_listings,
	ROUND(AVG(price), 2) AS average_price,
	MAX(price) AS maximum_price,
	MIN(price) AS minimum_price
FROM 
	listings
GROUP BY 
	city
ORDER BY 
	average_price;

--5. Which neighbourhoods or districts have the largest listing concentrations, where the data is sufficiently complete?
SELECT--analysing concentrations using neighbourhood
	neighbourhod,
	COUNT(listing_id) AS total_listings,
	COUNT(DISTINCT(host_id)) AS unique_hosts
FROM
	listings
WHERE
	neighbourhod IS NOT NULL
	AND listing_id IS NOT NULL
GROUP BY
	neighbourhod
HAVING 
	COUNT(listing_id) >= 10
ORDER BY
	total_listings DESC
LIMIT 5;
--analysing concentrations using district
SELECT
	district,
	COUNT(listing_id) AS total_listings,
	COUNT(DISTINCT(host_id)) AS unique_hosts
FROM
	listings
WHERE
	district IS NOT NULL
	AND listing_id IS NOT NULL
GROUP BY
	district
HAVING
	COUNT(listing_id) >= 10
ORDER BY
	total_listings DESC;

--6. Which listings have the highest available review scores?
SELECT
	listing_id,
	listing_name,
	review_scores_rating
FROM	
	listings
WHERE 
	review_scores_rating IS NOT NULL
ORDER BY 
	review_scores_rating DESC
LIMIT 15;--returning only the top 15 largest review scores

--7. How many reviews are recorded for each listing?
SELECT
    listings.listing_id,
    listings.listing_name,
    COUNT(reviews.review_id) AS total_reviews
FROM 
	listings 
LEFT JOIN
	reviews 
ON listings.listing_id = review.listings_id
GROUP BY
    listings.listing_id,
    listings.listing_name
ORDER BY
    total_reviews DESC;
	




	

	

