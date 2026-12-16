# Airbnb-market-performance
Airbnb Market Analysis Project
1. Project Overview’
This project focuses on analysing Airbnb listing and review data to generate insights into accommodation market characteristics, pricing patterns, geographical distribution and reviews of users on properties on Airbnb online platform.
The analysis uses two datasets: Listings and Reviews. The Listings dataset provides information about available Airbnb properties, hosts, locations, advertised prices and property characteristics. The Reviews dataset contains information about guest reviews associated with individual listings.
The project applies data cleaning, exploratory data analysis (EDA), SQL querying and data visualisation techniques to transform raw datasets into meaningful insights that can support business decision-making.
2. Business Problem
The short-term accommodation market is competitive, requiring marketplace stakeholders and property hosts to understand market dynamics, pricing patterns, geographical concentrations and customer satisfaction.
However, raw listing and review data may contain inconsistencies, missing values, duplicate records and other data quality issues that can affect the reliability of analytical findings.
This project seeks to address these challenges and answering questions about the online marketplace by examining Airbnb market data to identify patterns and trends that can provide a better understanding of the accommodation marketplace within 10 cities.
3. Project Objectives
The main objectives are to:
•	Examine the structure and quality of the supplied Airbnb datasets.
•	Clean and prepare the datasets for reliable analysis.
•	Analyse advertised accommodation prices across cities and local currencies.
•	Identify neighbourhoods and districts with the highest concentrations of listings.
•	Investigate property types and their distribution across locations.
•	Identify listings with the highest available guest review scores.
•	Examine the distribution of guest reviews across individual listings.
•	Generate actionable insights to support accommodation marketplace decisions.
4. Datasets
The project uses two CSV files:
4.1 Listings Dataset
The Listings dataset contains information about Airbnb properties and their hosts.
Variables include:
•	listing_id
•	listing_name
•	host_id
•	host_since
•	host_location
•	host_response_time
•	host_response_rate
•	host_acceptance_rate
•	host_is_superhost
•	host_total_listings_count
•	host_has_profile_pic
•	host_identity_verified
•	neighbourhood
•	district
•	city
•	latitude
•	longitude
•	property_type
•	room_type
•	accommodates
•	bedrooms
•	amenities
•	price
•	maximum_nights
•	minimum_nights
•	review_scores_rating
•	review_scores_accuracy
•	review_scores_cleanliness
•	review_scores_checkin
•	review_scores_communication
•	review_scores_location
•	review_scores_value
•	instant_bookable

4.2 Reviews Dataset
The Reviews dataset contains information about reviews associated with Airbnb listings.
Variables include:
•	review_id
•	listing_id
•	date
•	reviewer_id
5. Tools and Technologies
The following tools are used throughout the project:
Tool	Application
PostgreSQL	Data cleaning, transformation, querying and analysis.
pgAdmin 4	Database management and SQL querying.
PowerBI	Data visualisation and dashboard development.
	
GitHub	Project documentation, version control and portfolio presentation.
6. Data Preparation and Cleaning
Before conducting the analysis, the datasets undergo inspection and cleaning to improve data quality and consistency.
The preparation process includes:
•	Identifying missing and null values.
•	Investigating duplicate records.
•	Checking data types and correcting inconsistencies.
•	Converting numerical and string variables into appropriate data types.
•	Checking listing prices for invalid or unusual values.
•	Validating date formats.
•	Examining primary and foreign key relationships.
•	Investigating repeated review identifiers.
•	Assessing the completeness of geographical information.
All significant cleaning decisions and transformations are documented to maintain transparency and reproducibility.
7. Data Modelling
The project uses a relational data model connecting the Listings and Reviews datasets.
Proposed relationship:
Listings (one) -(Many) Reviews
•	listing_id serves as the primary key in the listings table.
•	listing_id serves as a foreign key in the reviews table.
•	One listing can be associated with multiple guest reviews.
The uniqueness and integrity of the proposed keys will be validated during data preparation.
8. Key Business Questions
The analysis seeks to answer the following questions:
1.	How do advertised prices vary across cities, within each local currency?
2.	Which neighbourhoods or districts have the largest listing concentrations, where the data is sufficiently complete?
3.	Which property types are most common?
4.	How many reviews are recorded for each listing?
5.	Which cities or neighbourhoods have the highest average advertised prices?
6.	What is the distribution of listings across different room types?
Additional questions may be introduced as the analysis progresses and new patterns emerge.
9. Analysis Approach
The project follows a structured analytical process:
Phase 1: Prepare and model the data
•	Importing and examining dataset structures.
•	Identify relevant variables.
•	Data cleaning
•	Validating primary keys
•	Determine record and column counts.
•	Assess data quality and relationships.
•	Create an appropriate data model
•	Document transformations
Phase 2: Analyse Airbnb market Performance
•	Investigate at least six questions provided under requirements
Phase 3: Development of dashboard
•	Airbnb market overview
•	Pricing and property analysis
•	Host performance analysis
•	Review activity and listing scores
•	Validate the dashboard
Phase 4: Produce business insights
•	Provide meaningful findings and actionable reccomendations

10. Project Limitations
The reliability and interpretation of the findings may be affected by:
•	Missing or incomplete geographical information.
•	Duplicate or repeated identifiers in the Reviews dataset.
•	Unusual or potentially invalid advertised prices.
•	Differences in local currencies across cities.
•	Listings with limited or no guest reviews.
•	The absence of actual booking, revenue and occupancy data.
•	The possibility that advertised availability does not represent actual booking activity.
•	Comparison of prices among cities because there is no variable for currency 
Consequently, the analysis primarily describes the characteristics of the supplied Airbnb listings and reviews rather than actual marketplace performance.
11. Expected Deliverables
The project is expected to produce:
•	A documented dataset inspection report.
•	Cleaned and analysis-ready datasets.
•	SQL scripts documenting data preparation and analysis.
•	Data analysis report.
•	PowerBI file and dashboard screenshots
•	Executive summary of findings and recommendations.
12. Conclusion
This project demonstrates the application of data analytics techniques to online accommodation marketplace data.
By combining listing characteristics with guest review information, the analysis aims to uncover meaningful patterns in advertised pricing, geographical distribution, property characteristics and customer satisfaction.
The findings will provide a data-driven perspective on the Airbnb accommodation marketplace and demonstrate how data analytics can support informed business decisions.
________________________________________
Project Status: Complete
Author: Sentle Leeu
Tools: PostgreSQL | pgAdmin 4 | PowerBI
Project Category: Data Analytics 


