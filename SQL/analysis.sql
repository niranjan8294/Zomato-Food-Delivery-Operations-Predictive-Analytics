SELECT 
    COUNT(ID) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Duration_Min,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Delivery_Rate_Pct,
    ROUND(AVG(Delivery_person_Ratings), 2) AS Avg_Rider_Rating,
    ROUND(AVG(Distance_km), 2) AS Avg_Distance_Km
FROM delivery_orders;

WITH CityStats AS (
    SELECT 
        City,
        COUNT(ID) AS Total_Orders,
        ROUND(AVG(Time_taken_min), 2) AS Avg_Duration_Min,
        ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Rate_Pct
    FROM delivery_orders
    WHERE City IS NOT NULL
    GROUP BY City
)
SELECT 
    City,
    Total_Orders,
    Avg_Duration_Min,
    Late_Rate_Pct,
    DENSE_RANK() OVER (ORDER BY Avg_Duration_Min ASC) AS Efficiency_Rank
FROM CityStats;

SELECT 
    Road_traffic_density,
    COUNT(ID) AS Volume,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(AVG(Prep_time_min), 2) AS Avg_Kitchen_Prep_Time,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Delivery_Pct
FROM delivery_orders
GROUP BY Road_traffic_density
ORDER BY Avg_Delivery_Time DESC;

SELECT 
    Weather_conditions,
    COUNT(ID) AS Order_Count,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Duration,
    ROUND(MIN(Time_taken_min), 2) AS Min_Duration,
    ROUND(MAX(Time_taken_min), 2) AS Max_Duration,
    ROUND(AVG(Distance_km), 2) AS Avg_Distance
FROM delivery_orders
GROUP BY Weather_conditions
ORDER BY Avg_Duration DESC;

WITH RiderMetrics AS (
    SELECT 
        City,
        Delivery_person_ID,
        COUNT(ID) AS Total_Deliveries,
        ROUND(AVG(Delivery_person_Ratings), 2) AS Avg_Rating,
        ROUND(AVG(Time_taken_min), 2) AS Avg_Speed_Min
    FROM delivery_orders
    WHERE City IS NOT NULL
    GROUP BY City, Delivery_person_ID
    HAVING COUNT(ID) >= 10
)
SELECT 
    City,
    Delivery_person_ID,
    Total_Deliveries,
    Avg_Rating,
    Avg_Speed_Min,
    ROW_NUMBER() OVER (PARTITION BY City ORDER BY Avg_Rating DESC, Total_Deliveries DESC) AS Rider_City_Rank
FROM RiderMetrics
ORDER BY City, Rider_City_Rank;

SELECT 
    Order_Hour,
    COUNT(ID) AS Order_Volume,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Pct
FROM delivery_orders
GROUP BY Order_Hour
ORDER BY Order_Hour ASC;

SELECT 
    multiple_deliveries AS Stacked_Orders_Count,
    COUNT(ID) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Order_Pct
FROM delivery_orders
GROUP BY multiple_deliveries
ORDER BY Stacked_Orders_Count ASC;

SELECT 
    Type_of_vehicle,
    COUNT(ID) AS Total_Rides,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Duration,
    ROUND(AVG(Distance_km), 2) AS Avg_Distance_Km,
    ROUND(AVG(Distance_km / (Time_taken_min / 60.0)), 2) AS Calculated_Speed_KmH
FROM delivery_orders
GROUP BY Type_of_vehicle
ORDER BY Avg_Delivery_Duration ASC;

SELECT 
    Vehicle_condition,
    COUNT(ID) AS Order_Count,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Time_Taken,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Failure_SLA_Rate
FROM delivery_orders
GROUP BY Vehicle_condition
ORDER BY Vehicle_condition ASC;

SELECT 
    Festival,
    COUNT(ID) AS Order_Count,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(AVG(Prep_time_min), 2) AS Avg_Prep_Time
FROM delivery_orders
GROUP BY Festival;

SELECT 
    CASE 
        WHEN Distance_km < 5 THEN 'Short (<5 km)'
        WHEN Distance_km BETWEEN 5 AND 10 THEN 'Medium (5-10 km)'
        WHEN Distance_km BETWEEN 10 AND 15 THEN 'Long (10-15 km)'
        ELSE 'Very Long (>15 km)'
    END AS Distance_Category,
    COUNT(ID) AS Volume,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(SUM(CASE WHEN Time_taken_min > 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS Late_Percentage
FROM delivery_orders
GROUP BY Distance_Category
ORDER BY Avg_Delivery_Time ASC;

SELECT 
    CASE 
        WHEN Delivery_person_Age < 25 THEN '18-24'
        WHEN Delivery_person_Age BETWEEN 25 AND 35 THEN '25-35'
        ELSE '36+'
    END AS Age_Group,
    COUNT(ID) AS Orders_Delivered,
    ROUND(AVG(Delivery_person_Ratings), 2) AS Avg_Rating,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM delivery_orders
GROUP BY Age_Group;

SELECT 
    Type_of_order,
    COUNT(ID) AS Total_Orders,
    ROUND(AVG(Prep_time_min), 2) AS Avg_Prep_Time,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Total_Time
FROM delivery_orders
GROUP BY Type_of_order;

WITH CriticalDelays AS (
    SELECT 
        City,
        Weather_conditions,
        Road_traffic_density,
        COUNT(ID) AS High_Delay_Orders
    FROM delivery_orders
    WHERE Time_taken_min > 40
    GROUP BY City, Weather_conditions, Road_traffic_density
)
SELECT 
    City,
    Weather_conditions,
    Road_traffic_density,
    High_Delay_Orders,
    DENSE_RANK() OVER (PARTITION BY City ORDER BY High_Delay_Orders DESC) AS Risk_Rank
FROM CriticalDelays
ORDER BY City, Risk_Rank;

SELECT 
    CASE 
        WHEN Delivery_person_Ratings >= 4.8 THEN 'Tier 1: Top Rated (4.8 - 5.0)'
        WHEN Delivery_person_Ratings BETWEEN 4.5 AND 4.79 THEN 'Tier 2: Good (4.5 - 4.79)'
        WHEN Delivery_person_Ratings BETWEEN 4.0 AND 4.49 THEN 'Tier 3: Average (4.0 - 4.49)'
        ELSE 'Tier 4: Needs Improvement (<4.0)'
    END AS Rating_Tier,
    COUNT(ID) AS Order_Volume,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Duration,
    ROUND(SUM(CASE WHEN Time_taken_min <= 30 THEN 1 ELSE 0 END) * 100.0 / COUNT(ID), 2) AS OnTime_SLA_Pct
FROM delivery_orders
GROUP BY Rating_Tier
ORDER BY Rating_Tier ASC;
