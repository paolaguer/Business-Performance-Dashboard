##################################################################################################
#------------------------------- OLA RIDE-HAILING APPLICATION -----------------------------------#
#------------------------ Generated SQL Queries for Tableau Importing ---------------------------#
##################################################################################################

-- Alter formatting to make date/time columns appear cleaner
ALTER TABLE ola_app.bookings
MODIFY COLUMN Date date;

ALTER TABLE ola_app.bookings
MODIFY COLUMN Time time;

#### Queries for Tableau Importing
-- 1. Total Successful Bookings and Revenue

CREATE VIEW successful_bookings AS
SELECT *
FROM ola_app.bookings
WHERE Booking_Status = 'Success';

-- 2. Average Ride Distance for each vehicle type

CREATE VIEW avg_distance_per_vehicle AS
SELECT Vehicle_Type, AVG(Ride_Distance) as avg_distance
FROM ola_app.bookings
GROUP BY Vehicle_Type;

-- 3. Total number of cancelled rides by customers vs. drivers
CREATE VIEW cancelled_rides_customers AS
SELECT COUNT(*) AS total_cancelled_rides_by_customers
FROM ola_app.bookings
WHERE Booking_Status = 'Canceled by Customer';

CREATE VIEW cancelled_rides_drivers AS
SELECT COUNT(*) AS total_cancelled_rides_by_drivers
FROM ola_app.bookings
WHERE Booking_Status = 'Canceled by Driver';

-- 4. Maximum, minimum, and average ratings for each vehicle type
CREATE VIEW ratings_per_vehicle AS
SELECT 	Vehicle_Type,
		MIN(Driver_Ratings) as min_driver_rating, MAX(Driver_Ratings) as max_driver_rating, ROUND(AVG(Driver_Ratings),2) as avg_driver_Rating,
		MIN(Customer_Rating) as min_customer_rating, MAX(Customer_Rating) as max_customer_rating, ROUND(AVG(Customer_Rating),2) as avg_customer_Rating
FROM ola_app.bookings
GROUP BY Vehicle_Type;

-- 5. List all incomplete rides with reason
CREATE VIEW incomplete_rides_tally AS
SELECT Incomplete_Rides_Reason, COUNT(Incomplete_Rides_Reason) as total_reason_count
FROM ola_app.bookings
WHERE Incomplete_Rides_Reason IS NOT NULL
GROUP BY Incomplete_Rides_Reason;

-- 6. List all cancelled rides by customers with reason
CREATE VIEW cancelled_rides_customers_tally AS
SELECT Canceled_Rides_by_Customer, COUNT(Canceled_Rides_by_Customer) as total_reason_count
FROM ola_app.bookings
WHERE Canceled_Rides_by_Customer IS NOT NULL
GROUP BY Canceled_Rides_by_Customer;

-- 7. List all cancelled rides by drivers with reason
CREATE VIEW cancelled_rides_drivers_tally AS
SELECT Canceled_Rides_by_Driver, COUNT(Canceled_Rides_by_Driver) as total_reason_count
FROM ola_app.bookings
WHERE Canceled_Rides_by_Driver IS NOT NULL
GROUP BY Canceled_Rides_by_Driver;

-- 8. Booking Value
CREATE VIEW booking_value_vehicle AS
SELECT Vehicle_Type, SUM(booking_value) as Total_Booking_Value
FROM ola_app.bookings
WHERE Booking_Status = "Success"
GROUP BY Vehicle_Type
ORDER BY Vehicle_Type;

-- 9. Cancellation Rate per Vehicle
CREATE VIEW total_cancelled_rides AS
SELECT Vehicle_Type, COUNT(Booking_ID) as Total_Cancelled_Rides
FROM ola_app.bookings
WHERE Booking_Status != "Success"
GROUP BY Vehicle_Type
ORDER BY Vehicle_Type;

-- 10. Payment Method Breakdown
CREATE VIEW payment_method_tally AS
SELECT Payment_Method, COUNT(Booking_ID) as Method_Tally
FROM ola_app.bookings
WHERE Booking_Status = "Success"
GROUP BY Payment_Method;

-- 11. Total Customers
CREATE VIEW total_customers AS
SELECT COUNT(DISTINCT Customer_ID) as Customer_Count
FROM ola_app.bookings;


##### Displaying all created views

SELECT *
FROM avg_distance_per_vehicle;

SELECT *
FROM cancelled_rides_customers;

SELECT *
FROM cancelled_rides_customers_tally;

SELECT *
FROM cancelled_rides_drivers;

SELECT *
FROM cancelled_rides_drivers_tally;

SELECT *
FROM incomplete_rides_tally;

SELECT *
FROM ratings_per_vehicle;

SELECT *
FROM successful_bookings;

SELECT *
FROM booking_value_vehicle;

SELECT Vehicle_Type, (Total_Cancelled_Rides/103024) as Vehicle_Cancellation_Rate
FROM total_cancelled_rides;

SELECT *
FROM payment_method_tally;