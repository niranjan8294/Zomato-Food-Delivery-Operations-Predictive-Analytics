DROP TABLE IF EXISTS delivery_orders;

CREATE TABLE delivery_orders (
    ID VARCHAR(20) PRIMARY KEY,
    Delivery_person_ID VARCHAR(30) NOT NULL,
    Delivery_person_Age DOUBLE,
    Delivery_person_Ratings DOUBLE,
    Restaurant_latitude DOUBLE,
    Restaurant_longitude DOUBLE,
    Delivery_location_latitude DOUBLE,
    Delivery_location_longitude DOUBLE,
    Order_Date DATE,
    Time_Orderd VARCHAR(10),
    Time_Order_picked VARCHAR(10),
    Weather_conditions VARCHAR(30),
    Road_traffic_density VARCHAR(20),
    Vehicle_condition INT,
    Type_of_order VARCHAR(30),
    Type_of_vehicle VARCHAR(30),
    multiple_deliveries INT,
    Festival VARCHAR(10),
    City VARCHAR(30),
    Time_taken_min INT,
    Distance_km DOUBLE,
    Time_Orderd_min DOUBLE,
    Time_Order_picked_min DOUBLE,
    Prep_time_min DOUBLE,
    Order_Hour INT,
    Is_Late INT
);

CREATE INDEX idx_city_traffic ON delivery_orders(City, Road_traffic_density);
CREATE INDEX idx_rider_perf ON delivery_orders(Delivery_person_ID, Delivery_person_Ratings);
CREATE INDEX idx_order_date ON delivery_orders(Order_Date);
CREATE INDEX idx_weather ON delivery_orders(Weather_conditions);
