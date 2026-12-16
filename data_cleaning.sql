	-- Data cleaning processes

--confirmation that all columns data types are set to text 
SELECT 
	column_name, 
	data_type
FROM
	information_schema.columns
WHERE 
	table_name = 'listings';

--Confirmation that all the data types are set to text in the Reviews table
SELECT 
	column_name,
	data_type
FROM 
	information_schema.columns
WHERE 
	table_name = 'reviews';

--Change column data types permanently for the Listings table
--listing_id
ALTER TABLE listings
ALTER COLUMN listing_id TYPE BIGINT
USING listing_id::BIGINT;

--confirmation that text to big-interger executed 
SELECT 
	listing_id
FROM
	listings;

--listing_name data type is already set to text so there is no need to change it

--host_id data type
ALTER TABLE listings
ALTER COLUMN host_id TYPE BIGINT
USING host_id::BIGINT;

--confirmation
SELECT
	host_id
FROM
	listings;

--converting the date format so that postresql can recognize it
SELECT 
	TO_DATE(host_since, 'MM/DD/YYYY')
FROM
	listings;

--host_since data type
ALTER TABLE listings
ALTER COLUMN host_since TYPE DATE
USING TO_DATE(host_since, 'MM/DD/YYYY');

--confirmation
SELECT 
	host_since
FROM 
	listings

--host_location data type is already set to text so there is no need to change it

--host_response_time data type
ALTER TABLE listings
ALTER COLUMN host_response_time TYPE VARCHAR(50)
USING host_response_time::VARCHAR(50);

--host_response_rate, input NULL where there are empty strings
UPDATE listings
SET host_response_rate = NULL
WHERE host_response_rate = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN host_response_rate TYPE NUMERIC(3,2)
USING host_response_rate::NUMERIC(3,2);

--host_acceptance_rate, input NULL where there are empty strings
UPDATE listings
SET host_acceptance_rate = NULL
WHERE host_acceptance_rate = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN host_acceptance_rate TYPE NUMERIC(3,2)
USING host_acceptance_rate::NUMERIC(3,2);

--host_is_superhost data type
ALTER TABLE listings
ALTER COLUMN host_is_superhost TYPE CHAR(1)
USING host_is_superhost::CHAR(1);

--host_total_listings_count data type
ALTER TABLE listings
ALTER COLUMN host_total_listings_count TYPE INT
USING host_total_listings_count::INT
--input NULL where there are empty strings then execute the above query
SET host_total_listings_count = NULL
WHERE host_total_listings_count = '';

--host_has_profile_pic
ALTER TABLE listings
ALTER COLUMN host_has_profile_pic TYPE CHAR(1)
USING host_has_profile_pic::CHAR(1);

--host_identity_verified
ALTER TABLE listings
ALTER COLUMN host_identity_verified TYPE CHAR(1)
USING host_identity_verified::CHAR(1);

--neighbourhod data type is already set to text so there is no need to change it

--district
ALTER TABLE listings
ALTER COLUMN district TYPE VARCHAR(100)
USING district::VARCHAR(100);

--city
ALTER TABLE listings
ALTER COLUMN city TYPE VARCHAR(100)
USING city::VARCHAR(100);

--latitude
ALTER TABLE listings
ALTER COLUMN latitude TYPE NUMERIC(10,7)
USING latitude::NUMERIC(10,7);

--longitude
ALTER TABLE listings 
ALTER COLUMN longitude TYPE NUMERIC(10,7)
USING longitude::NUMERIC(10,7);

--property_type data type is already set to text so there is no need to change it

--room_type
ALTER TABLE listings
ALTER COLUMN room_type TYPE VARCHAR(50)
USING room_type::VARCHAR(50);

--accommodates
ALTER TABLE listings
ALTER COLUMN accommodates TYPE INT
USING accommodates::INT;

--bedrooms
ALTER TABLE listings
ALTER COLUMN bedrooms TYPE INT
USING bedrooms::INT;

--amenities data type is already set to text so there is no need to change it

--price
ALTER TABLE listings
ALTER COLUMN price TYPE NUMERIC(12,2)
USING price::NUMERIC(12,2);

--minimum_nights
ALTER TABLE listings
ALTER COLUMN minimum_nights TYPE INT
USING minimum_nights::INT;

--maximum_nights
ALTER TABLE listings
ALTER COLUMN maximum_nights TYPE INT
USING maximum_nights::INT;

--review_scores_rating
UPDATE listings
SET review_scores_rating = NULL
WHERE review_scores_rating = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN review_scores_rating TYPE INT
USING review_scores_rating::INT;

--review_scores_accuracy
ALTER TABLE listings
ALTER COLUMN review_scores_accuracy TYPE INT
USING review_scores_accuracy::INT;
--input NULL where there are empty strings then execute the above query
UPDATE listings 
SET review_scores_accuracy = NULL
WHERE review_scores_accuracy = '';

--review_scores_cleanliness, input NULL where there are empty strings
UPDATE listings
SET review_scores_cleanliness = NULL
WHERE review_scores_cleanliness = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN review_scores_cleanliness TYPE INT
USING review_scores_cleanliness::INT;

--review_scores_checkin, input NULL where there are empty strings
UPDATE listings
SET review_scores_checkin = NULL
WHERE review_scores_checkin = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN review_scores_checkin TYPE INT
USING review_scores_checkin::INT;

--review_scores_communication, input NULL where there are empty strings
UPDATE listings 
SET review_scores_communication = NULL
WHERE review_scores_communication = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN review_scores_communication TYPE INT
USING review_scores_communication::INT;

--review_scores_location, input NULL where there are empty strings
UPDATE listings
SET review_scores_location = NULL
WHERE review_scores_location = '';
--change the data type
ALTER TABLE listings
ALTER COLUMN review_scores_location TYPE INT
USING review_scores_location::INT;

--review_scores_value, input NULL where there are empty strings
UPDATE listings
SET review_scores_value = NULL
WHERE review_scores_value = '';
--change teh data type
ALTER TABLE listings
ALTER COLUMN review_scores_value TYPE INT
USING review_scores_value::INT;

--instant_bookable 
ALTER TABLE listings
ALTER COLUMN instant_bookable TYPE CHAR(1)
USING instant_bookable::CHAR(1);


--Change column data types permanently for the Reviews dataset
--listings_id
ALTER TABLE reviews
ALTER COLUMN listings_id TYPE BIGINT
USING listings_id::BIGINT;

--review_id
ALTER TABLE reviews
ALTER COLUMN review_id TYPE BIGINT
USING review_id::BIGINT;

--date
ALTER TABLE reviews
ALTER COLUMN date_ TYPE DATE
USING date_::DATE;

--reviewer-id
ALTER TABLE reviews
ALTER COLUMN reviewer_id TYPE BIGINT
USING reviewer_id::BIGINT;

--Replace empty strings with Null
UPDATE listings
SET
    listing_name = NULLIF(listing_name, ''),
    host_location = NULLIF(host_location, ''),
    host_response_time = NULLIF(host_response_time, ''),
    host_is_superhost = NULLIF(host_is_superhost, ''),
    host_has_profile_pic = NULLIF(host_has_profile_pic, ''),
    host_identity_verified = NULLIF(host_identity_verified, ''),
    neighbourhod = NULLIF(neighbourhod, ''),
    district = NULLIF(district, ''),
    city = NULLIF(city, ''),
    property_type = NULLIF(property_type, ''),
    room_type = NULLIF(room_type, ''),
    bedrooms = NULLIF(bedrooms, ''),
    amenities = NULLIF(amenities, ''),
    instant_bookable = NULLIF(instant_bookable, '');

--Identifying if there are missing values in the reviews dataset
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) - COUNT(listings_id) AS missing_listings_id,
	COUNT(*) - COUNT(review_id) AS missing_review_id,
	COUNT(*) - COUNT(date_) AS missing_date_,
	COUNT(*) - COUNT(reviewer_id) AS missing_reviewer_id
FROM
	reviews;--none found

--Identifying if there are missing values in the listings dataset
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) - COUNT(listing_id) AS missing_listings_id,
	COUNT(*) - COUNT(listing_name) AS missing_listing_name,
	COUNT(*) - COUNT(host_id) AS missing_host_id,
	COUNT(*) - COUNT(host_since) AS missing_host_since,
	COUNT(*) - COUNT(host_location) AS missing_host_location,
	COUNT(*) - COUNT(host_response_time) AS missing_host_response_time,
	COUNT(*) - COUNT(host_response_rate) AS missing_host_response_rate,
	COUNT(*) - COUNT(host_acceptance_rate) AS missing_host_acceptance_rate,
	COUNT(*) - COUNT(host_is_superhost) AS missing_host_is_superhost,
	COUNT(*) - COUNT(host_total_listings_count) AS missing_host_total_listings_count,
	COUNT(*) - COUNT(host_has_profile_pic) AS missing_host_has_profile_pic,
	COUNT(*) - COUNT(host_identity_verified) AS missing_host_identity_verified,
	COUNT(*) - COUNT(neighbourhod) AS missing_neighborhod,
	COUNT(*) - COUNT(district) AS missing_district,
	COUNT(*) - COUNT(city) AS missing_city,
	COUNT(*) - COUNT(latitude) AS missing_latitude,
	COUNT(*) - COUNT(longitude) AS missing_longitude,
	COUNT(*) - COUNT(property_type) AS missing_property_type,
	COUNT(*) - COUNT(room_type) AS missing_room_type,
	COUNT(*) - COUNT(accommodates) AS missing_accommodates, 
	COUNT(*) - COUNT(bedrooms) AS missing_bedrooms,
	COUNT(*) - COUNT(amenities) AS missing_amenities,
	COUNT(*) - COUNT(price) AS missing_price,
	COUNT(*) - COUNT(minimum_nights) AS missing_minimum_nights,
	COUNT(*) - COUNT(maximum_nights) AS missing_maximum_nights,
	COUNT(*) - COUNT(review_scores_rating) AS missing_review_scores_rating,
	COUNT(*) - COUNT(review_scores_accuracy) AS missing_review_scores_accuracy,
	COUNT(*) - COUNT(review_scores_cleanliness) AS missing_review_scores_cleanliness,
	COUNT(*) - COUNT(review_scores_checkin) AS missing_review_scores_checkin,
	COUNT(*) - COUNT(review_scores_communication) AS missing_review_scores_communication,
	COUNT(*) - COUNT(review_scores_location) AS missing_review_scores_location,
	COUNT(*) - COUNT(review_scores_value) AS missing_review_scores_value,
	COUNT(*) - COUNT(instant_bookable) AS missing_instant_bookable
FROM
	listings;--max missing values found in the district field, 242700  
	
--Investigating 160 repeated review ids in the reviews table
--the following query displays every review_id that appears more than once and the number of times it occurs
SELECT	
	review_id,
	COUNT(*) AS occurences
FROM 
	reviews
GROUP BY
	review_id
HAVING 
	COUNT(*) > 1
ORDER BY occurences DESC;
--there are 160 reviewd_ids that occur twice

--visualizing all the columns for the review_ids that appear more than once to check whether the records have identical values across columns
SELECT *
FROM reviews 
WHERE review_id IN (
	SELECT	review_id
	FROM	reviews
	GROUP BY	review_id
	HAVING 	COUNT(*) > 1 
	) 
ORDER BY review_id; 
--the records for the review_id, date_ and reviewer_id have identical values except for the listings_id, therefore this is a data problem. A review_id pointing to two listings is contradictory

--delete the 160 review_id records that occur twice in the reviews dataset
DELETE FROM reviews
WHERE review_id IN (
	SELECT review_id
	FROM reviews
	GROUP BY review_id
	HAVING COUNT(*) > 1
	) --following the deletion, the review_id is considered primary key in the reviews table confidently

--counting the total records left after deletion 
SELECT 
	COUNT(*) AS total_records
FROM reviews --new total reviews records is 5 372 823

--validate the listing-to-review relationship
SELECT 
	COUNT (*) AS unmatched_reviews
FROM reviews
LEFT JOIN listings
 ON listings.listing_id = reviews.listings_id
WHERE listings.listing_id = NULL;
--the result of the above query is 0, meaning every review references an existing listing

--Identifying listings that have no associated reviews
SELECT 
	COUNT(*) AS listings_without_reviews
FROM listings
LEFT JOIN reviews
 ON listings.listing_id = reviews.listings_id
WHERE reviews.listings_id = NULL;
--the result is 0, which means there are no listings without reviews

SELECT --checking if there are duplicates listing_id in the listings table
	listing_id,
	COUNT(*)
FROM 
	listings
GROUP BY 
	listing_id
HAVING COUNT(*) > 1;

SELECT
    listing_id,
    city,
    price,
    COUNT(review_id) AS total_reviews
FROM listings 
LEFT JOIN reviews 
    ON listings.listing_id = reviews.listings_id
GROUP BY
    listing_id,
    city,
    price;
	
--Verifying data integrity and cleaning where needed in string variables
SELECT --firstly take a look at their structures
	host_location,
	host_response_time,
	host_is_superhost,
	host_has_profile_pic,
	host_identity_verified,
	neighbourhod,
	district,
	city,
	property_type,
	room_type,
	amenities,
	instant_bookable
FROM listings;

--group the records of host_response_time, property_type, city, and room_type to verify possible outputs and any need to trim unnecessary spaces
SELECT
	host_response_time
FROM listings
GROUP BY
	host_response_time;

SELECT
	property_type
FROM listings
GROUP BY 
	property_type;

SELECT
	room_type
FROM listings
GROUP BY 
	room_type;

SELECT 
	city
FROM listings
GROUP BY 
	city;
--data quality is perfect

--checking the length of fields with 1 character
SELECT
	LENGTH(instant_bookable) AS letters_instant_bookable
FROM listings
GROUP BY LENGTH(instant_bookable);

SELECT
	LENGTH(host_has_profile_pic) AS letters_host_has_profile_pic
FROM listings
GROUP BY LENGTH(host_has_profile_pic);

SELECT
	LENGTH(host_identity_verified) AS letters_host_identity_verified
FROM listings
GROUP BY LENGTH(host_identity_verified);

SELECT	
	LENGTH(host_is_superhost) AS letters_host_is_superhost
FROM listings
GROUP BY LENGTH(host_is_superhost);
--all good

--Verifying data integrity and final cleaning where needed in numeric fields

SELECT --firstly take a look at their structures
	listing_id,
	host_id,
	host_response_rate,
	host_acceptance_rate,
	host_total_listings_count,
	accommodates,
	bedrooms,
	price,
	minimum_nights,
	maximum_nights,
	review_scores_rating,
	review_scores_accuracy,
	review_scores_cleanliness,
	review_scores_checkin,
	review_scores_communication,
	review_scores_location,
	review_scores_value
FROM listings; 

--verify host response rate to take a look at rates less than 1 
SELECT
	host_response_rate 
FROM listings
WHERE host_response_rate < 1;

--validating prices across cities
SELECT 
	city,
	price
FROM 
	listings
GROUP BY
	city,
	price
ORDER BY
	price;--output show that there are prices equaling 0 and 1

--Deleting prices equaling 0.00 since it is not possible to have listing that its price is less than 1.00
DELETE FROM
	listings
WHERE 
	price = 0.00;

--investigating the price value equaling 0
SELECT
    listing_id,
    city,
    property_type,
    room_type,
    price
FROM 
	listings
WHERE
	price = 1.00
ORDER BY 
	city;--output shows only one listing has a price of 1.00, a property type of a tent

--visualize the listings and property type(tent) of Hong Kong
SELECT 
	city,
	property_type,
	price
FROM
	listings
WHERE
	property_type = 'Tent'
	AND city = 'Hong Kong';
--the price 1.00 is suspicious because other tents' price in Hong Kong range in the 100s

--delete the rows where the tents' price equal 1.00
DELETE FROM
	listings
WHERE 
	price = 1.00;

--cleaning host_location where the records are symbols to null
UPDATE	listings
SET	host_location = NULL
WHERE	host_location = '-';

UPDATE	listings
SET	host_location = NULL
WHERE host_location = '.';

UPDATE listings
SET host_location = NULL
WHERE host_location = '';

	