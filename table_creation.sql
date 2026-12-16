CREATE TABLE listings (
	listing_id TEXT,
	listing_name TEXT,
	host_id TEXT,
	host_since TEXT,
	host_location TEXT,
	host_response_time TEXT,
	host_response_rate TEXT,
	host_acceptance_rate TEXT,
	host_is_superhost TEXT,
	host_total_listings_count TEXT,
	host_has_profile_pic TEXT,
	host_identity_verified TEXT,
	neighbourhod TEXT,
	district TEXT,
	city TEXT,
	latitude TEXT,
	longitude TEXT,
	property_type TEXT,
	room_type TEXT,
	accommodates TEXT,
	bedrooms TEXT,
	amenities TEXT,
	price TEXT,
	minimum_nights TEXT,
	maximum_nights TEXT,
	review_scores_rating TEXT,
	review_scores_accuracy TEXT,
	review_scores_cleanliness TEXT,
	review_scores_checkin TEXT,
	review_scores_communication TEXT,
	review_scores_location TEXT,
	review_scores_value TEXT,
	instant_bookable TEXT
	);

CREATE TABLE reviews(
	listing_id TEXT,
	review_id TEXT,
	date_ TEXT,
	reviewer_id TEXT
	);









	
	
	

