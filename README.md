# Restaurant_ratings_analysis_project

This project analyzes restaurant consumer behavior, customer preferences, restaurant ratings, and cuisine demand patterns to identify market opportunities and support data-driven business decisions.

The analysis combines customer demographics, restaurant information, cuisine offerings, and rating data to answer key business questions such as:
Which restaurants receive the highest ratings?
What cuisines are most preferred by consumers?
How do consumer demographics influence restaurant choices?
Which cuisine categories have high demand but limited supply?
What opportunities exist for restaurant expansion?

The project was developed using PostgreSQL for data storage and transformation and Power BI for interactive dashboard development.

Business Problem
Restaurant owners and investors need to understand consumer preferences and market gaps to make informed decisions about:

Restaurant expansion
Menu optimization
Target customer segmentation
New restaurant investments
Marketing strategies

Without data-driven insights, businesses risk investing in oversaturated cuisine categories or targeting the wrong customer segments.
This analysis identifies high-value opportunities by examining the relationship between consumer demand and restaurant supply.

Objectives
The project aims to:
Analyze consumer demographics and dining preferences
Evaluate restaurant performance using customer ratings
Identify top-performing restaurants and cuisines
Understand customer spending behavior
Discover cuisine demand-supply gaps
Provide actionable recommendations for stakeholders

Dataset Description
The dataset contains five related tables.
Table
Description
Records
consumers
Customer demographic information
138
restaurants
Restaurant details
130
ratings
Customer ratings for restaurants
1,161
restaurant_cuisines
Cuisine types offered by restaurants
112
consumer_preferences
Consumer preferred cuisines
330
Key Fields
consumers
consumer_id
age
occupation
budget
smoker
transportation_method
restaurants
restaurant_id
name
city
state
alcohol_service
price
ratings
consumer_id
restaurant_id
overall_rating
food_rating
service_rating
restaurant_cuisines
restaurant_id
cuisine
consumer_preferences
consumer_id
preferred_cuisine

Tools and Technologies
PostgreSQL 18
pgAdmin 4
Power BI Desktop
Power Query
DAX

Data Preparation
Data Import
CSV files were imported into PostgreSQL using pgAdmin 4.
Data Validation
The following checks were performed:
Verified row counts across all tables
Checked for missing values
Validated data types
Confirmed primary and foreign key relationships
Identified duplicate records
Data Cleaning
Key cleaning activities included:
Converted rating columns to numeric values where required
Standardized text values
Removed blank and unknown categories from visuals
Created age group categories
Validated restaurant and consumer identifiers

Age Group Logic
DAX
Copy code
Age Group =
SWITCH(
    TRUE(),
    consumers[age] < 20, "Under 20",
    consumers[age] <= 29, "20-29",
    consumers[age] <= 39, "30-39",
    "40+"
)

Data Model
The dashboard uses a star schema approach.
Relationships
Plain text
Copy code
consumers (1) ─────── (*) ratings

consumers (1) ─────── (*) consumer_preferences

restaurants (1) ─────── (*) ratings

restaurants (1) ─────── (*) restaurant_cuisines
Cross-Filter Settings
restaurants ↔ restaurant_cuisines → Both
All other relationships → Single

Key Measures
Total Consumers
DAX
Copy code
Total Consumers =
DISTINCTCOUNT(consumers[consumer_id])

Total Restaurants
DAX
Copy code
Total Restaurants =
DISTINCTCOUNT(restaurants[restaurant_id])

Total Ratings
DAX
Copy code
Total Ratings =
COUNTROWS(ratings)

Average Food Rating
DAX
Copy code
Average Food Rating =
AVERAGE(ratings[food_rating])

Dashboard Components
KPI Cards
Total Consumers
Total Restaurants
Total Ratings
Average Food Rating

Visualizations
Top 10 Restaurants by Average Rating
Top 10 Cuisines by Average Rating
Consumer Budget Distribution
Consumers by Age Group
Top 10 Cuisine Demand-Supply Gaps
Slicers
Occupation
Budget
Smoker Status

Key Insights
Consumers aged 20–29 represent the largest customer segment.
Students account for the majority of restaurant customers.
Medium-budget consumers dominate the market.
Public transportation is the most common transportation method.
Several cuisine categories exhibit high demand but limited supply.
Highly rated restaurants consistently outperform competitors across food and service metrics.

Recommendations
Expand High-Demand, Low-Supply Cuisines
Restaurant operators should prioritize investment in cuisines with significant demand-supply gaps.

Target Young Consumers
Marketing campaigns should focus on consumers aged 20–29, who represent the largest customer segment.

Develop Medium-Priced Offerings
Since most customers belong to the medium-budget segment, restaurants should maintain affordable pricing strategies.

Optimize Accessibility
Given the high use of public transportation, restaurants should consider locations near transit hubs.

Improve Customer Experience
Restaurants with higher food and service ratings achieve stronger customer satisfaction and should be used as performance benchmarks.

Conclusion
This project demonstrates how PostgreSQL and Power BI can be integrated to transform raw restaurant data into actionable business insights.
By combining consumer demographics, restaurant performance metrics, and cuisine preference analysis, the dashboard helps stakeholders identify market opportunities, understand customer behavior, and make informed strategic decisions.


