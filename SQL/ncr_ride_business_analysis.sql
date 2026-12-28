
--1) RIDE BOOKING PRFORMANCE OPTIMIZATION
-- THE COMPANY WANTS TO UNDERSTAND OVERALL BOOKING PERFOMANCE AND IDENTIFY WHERERIDES ARE BEING LOST

-- analyze how many bookings are cancelled vs complete vs incomplete
SELECT booking_status,COUNT(booking_status) 
FROM ncr_ride_bookings
GROUP BY booking_status;

-- booking performance by vihicle type
SELECT vehicle_type, COUNT(vehicle_type)
FROM ncr_ride_bookings
GROUP BY vehicle_type;

-- booking trends by month/time
SELECT EXTRACT(MONTH from date) AS months , COUNT(*) AS total_bookings 
FROM ncr_ride_bookings
GROUP BY EXTRACT(MONTH from date)
ORDER BY months;

SELECT EXTRACT(HOUR from time) AS hours , COUNT(*) AS total_bookings 
FROM ncr_ride_bookings
GROUP BY EXTRACT(HOUR from time)
ORDER BY COUNT(*);



-- 2)REVENUE AND VECHILE PROFITABLITY
-- DIFFERENT VEHICLE TYPES GENERATES DIFFERENT LEVELS OF REVENUE BUT THE COMPANY DOESN'T KNOW WHICH ONE PERFORM BEST


-- total revenue by vehicle type
SELECT vehicle_type , SUM(booking_value) AS total_revenue
FROM ncr_ride_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type;

-- Average booking value by vehicle type
SELECT vehicle_type , ROUND(AVG(booking_value),2) AS avg_revenue
FROM ncr_ride_bookings
GROUP BY vehicle_type;



-- 3) RIDE CNCELLATION REDUCTION
-- A SIGNIFICANT NUMBER OF POTENTIAL RIDES ARE LSOT BECAUSE CUSTOMERS OR DRIVRES CANCEL BOOKINGS

-- customer vs driver cancellation 
SELECT 
	SUM(cancelled_rides_by_driver) AS Driver_cancellation,
	SUM(cancelled_rides_by_customer) AS Customer_cancellation
FROM ncr_ride_bookings;


-- top cancellation reasons
SELECT reason_for_cancelling_by_customer,COUNT(*) AS TOTAL_COUNTS
FROM ncr_ride_bookings
GROUP BY reason_for_cancelling_by_customer 
HAVING reason_for_cancelling_by_customer != 'Not Applicable'
ORDER BY COUNT(*) DESC ;

SELECT driver_cancellation_reason,COUNT(*) AS TOTAL_COUNTS
FROM ncr_ride_bookings
GROUP BY driver_cancellation_reason 
HAVING driver_cancellation_reason != 'Not Applicable'
ORDER BY COUNT(*) DESC ;

-- cancellation rate by vehicle type
SELECT 
	vehicle_type,
	SUM(cancelled_rides_by_driver) AS Driver_cancels,
	SUM(cancelled_rides_by_customer) AS Customre_cancels,
	ROUND(
        (SUM(cancelled_rides_by_driver) + SUM(cancelled_rides_by_customer)) * 100.0
        / COUNT(*), 2
    ) AS cancellation_rat
FROM ncr_ride_bookings
GROUP BY  vehicle_type;


-- 4) LOCATION AND ROUTE OPTIMIZATION
-- SOME PICKUP LOCATIONS AND ROUTES HAVE MUCH HIGHER DEMAND THAN OTHERS, BUT THE COMPANY DOESN'T KNOW WHERE THE ADDITIONAL RESOURSES RE NEEDED

-- top pickups and drop locations by bookings
SELECT pickup_location, COUNT(*) AS total_pickups
FROM ncr_ride_bookings
GROUP BY pickup_location
ORDER BY COUNT(*) DESC;

SELECT drop_location, COUNT(*) AS total_drops
FROM ncr_ride_bookings
GROUP BY drop_location
ORDER BY COUNT(*) DESC;


-- most popular pickup and drop route
SELECT pickup_location, drop_location, COUNT(*) AS total_bookings
FROM ncr_ride_bookings 
WHERE booking_status='Completed'
GROUP BY pickup_location, drop_location
ORDER BY COUNT(*) DESC;

-- cacellation rate by pickup location
WITH cancellation_table AS (
    SELECT *
    FROM ncr_ride_bookings
    WHERE booking_status = 'Cancelled by Driver'
       OR booking_status = 'Cancelled by Customer'
)
SELECT
    pickup_location,
    COUNT(*)
FROM cancellation_table
GROUP BY pickup_location;


--5) CUSTOMER EXPERIENCE IMPROVEMENT
-- LONG WAITING TIMES ANd INCOMPLETE RIDES MAY NEGETIVELY EFFECT CUSTOMER SATISFACTION

-- avg VTAT and CTAT by vehicle type
SELECT vehicle_type ,ROUND(AVG(avg_vtat),2), ROUND(avg(avg_ctat),2)
FROM ncr_ride_bookings 
GROUP BY vehicle_type;

-- customer ratings by vehicle type
SELECT vehicle_type, ROUND(AVG(customer_rating),2)
FROM ncr_ride_bookings
GROUP BY vehicle_type;

-- incomplete rides and their reasons
SELECT
    incomplete_rides_reason,
    COUNT(*) AS total_incomplete_rides
FROM ncr_ride_bookings
WHERE booking_status = 'Incomplete'
GROUP BY incomplete_rides_reason
ORDER BY total_incomplete_rides DESC;



-- 6) Completion rate by vehicle type
-- Which vehicle types have the highest and lowest ride completion rates?

SELECT
    vehicle_type,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER (WHERE booking_status = 'Completed') AS completed_rides,
    ROUND(
        COUNT(*) FILTER (WHERE booking_status = 'Completed') * 100.0
        / COUNT(*), 2
    ) AS completion_rate
FROM ncr_ride_bookings
GROUP BY vehicle_type
ORDER BY completion_rate DESC;


--Revenue trends by month
SELECT
    EXTRACT(MONTH FROM date) AS month,
    SUM(booking_value) AS monthly_revenue
FROM ncr_ride_bookings
WHERE booking_status = 'Completed'
GROUP BY
    EXTRACT(MONTH FROM date)
ORDER BY  month;

-- Average ride distance by vehicle type
SELECT
    vehicle_type,
    ROUND(AVG(ride_distance), 2) AS avg_ride_distance,
    MIN(ride_distance) AS shortest_ride,
    MAX(ride_distance) AS longest_ride
FROM ncr_ride_bookings
WHERE booking_status = 'Completed'
  AND ride_distance IS NOT NULL
GROUP BY vehicle_type
ORDER BY avg_ride_distance DESC;



SELECT * FROM ncr_ride_bookings ORDER BY booking_id;