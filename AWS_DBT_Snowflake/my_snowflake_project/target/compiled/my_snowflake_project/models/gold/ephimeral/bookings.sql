

WITH bookings AS
(
    SELECT 
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        BOOKING_CREATED_AT
    FROM
         AIRBNB.gold.obt
)
SELECT * FROM bookings