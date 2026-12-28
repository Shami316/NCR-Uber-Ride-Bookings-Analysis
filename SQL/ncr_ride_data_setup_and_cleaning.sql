CREATE TABLE ncr_ride_bookings (
    date DATE,
    time TIME,
    booking_id VARCHAR(50),
    booking_status VARCHAR(50),
    customer_id VARCHAR(50),
    vehicle_type VARCHAR(50),
    pickup_location VARCHAR(100),
    drop_location VARCHAR(100),
    avg_vtat NUMERIC,
    avg_ctat NUMERIC,
    cancelled_rides_by_customer INTEGER,
    reason_for_cancelling_by_customer VARCHAR(255),
    cancelled_rides_by_driver INTEGER,
    driver_cancellation_reason VARCHAR(255),
    incomplete_rides INTEGER,
    incomplete_rides_reason VARCHAR(255),
    booking_value NUMERIC,
    ride_distance NUMERIC,
    driver_ratings NUMERIC,
    customer_rating NUMERIC,
    payment_method VARCHAR(50)
);

SELECT * FROM ncr_ride_bookings ORDER BY booking_id;

SELECT COUNT(*) FROM ncr_ride_bookings ;

SELECT
    booking_id,
    COUNT(*) AS total_rows
FROM ncr_ride_bookings
GROUP BY booking_id
HAVING COUNT(*) > 1
ORDER BY total_rows DESC;

SELECT *
FROM ncr_ride_bookings
WHERE booking_id IN (
    SELECT booking_id
    FROM ncr_ride_bookings
    GROUP BY booking_id
    HAVING COUNT(*) > 1
)
ORDER BY booking_id, date, time;



SELECT
    COUNT(*) - COUNT(avg_vtat) AS vtat_nulls,
    COUNT(*) - COUNT(avg_ctat) AS ctat_nulls,
    COUNT(*) - COUNT(cancelled_rides_by_customer) AS customer_cancel_nulls,
    COUNT(*) - COUNT(cancelled_rides_by_driver) AS driver_cancel_nulls,
    COUNT(*) - COUNT(incomplete_rides) AS incomplete_nulls,
    COUNT(*) - COUNT(booking_value) AS booking_value_nulls,
    COUNT(*) - COUNT(ride_distance) AS distance_nulls,
    COUNT(*) - COUNT(driver_ratings) AS driver_rating_nulls,
    COUNT(*) - COUNT(customer_rating) AS customer_rating_nulls,
    COUNT(*) - COUNT(payment_method) AS payment_method_nulls
FROM ncr_ride_bookings;


SELECT
    booking_status,
    COUNT(*) AS total_bookings
FROM ncr_ride_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;


UPDATE ncr_ride_bookings
SET cancelled_rides_by_customer = 0
WHERE cancelled_rides_by_customer IS NULL;

UPDATE ncr_ride_bookings
SET cancelled_rides_by_driver = 0
WHERE cancelled_rides_by_driver IS NULL;

UPDATE ncr_ride_bookings
SET incomplete_rides = 0
WHERE incomplete_rides IS NULL;


UPDATE ncr_ride_bookings
SET reason_for_cancelling_by_customer = 'Not Applicable'
WHERE reason_for_cancelling_by_customer IS NULL;

UPDATE ncr_ride_bookings
SET driver_cancellation_reason = 'Not Applicable'
WHERE driver_cancellation_reason IS NULL;

UPDATE ncr_ride_bookings
SET incomplete_rides_reason = 'Not Applicable'
WHERE incomplete_rides_reason IS NULL;




SELECT
    booking_id,
    avg_vtat,
    avg_ctat,
    booking_value,
    ride_distance,
    driver_ratings,
    customer_rating
FROM ncr_ride_bookings
WHERE avg_vtat < 0
   OR avg_ctat < 0
   OR booking_value < 0
   OR ride_distance < 0
   OR driver_ratings < 0
   OR driver_ratings > 5
   OR customer_rating < 0
   OR customer_rating > 5;


SELECT DISTINCT booking_status
FROM ncr_ride_bookings;


SELECT DISTINCT vehicle_type
FROM ncr_ride_bookings;

SELECT DISTINCT payment_method
FROM ncr_ride_bookings;


SELECT * FROM ncr_ride_bookings ORDER BY booking_id;
