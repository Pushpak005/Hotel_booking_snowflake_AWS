{{ 
  config(
        materialized = 'incremental',
        unique_key = 'booking_id'
   )
}}

SELECT
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ multiply('NIGHTS_BOOKED','BOOKING_AMOUNT',2) }} AS TOTAL_AMOUNT,
    SERVICE_FEE,
    CLEANING_FEE,
    BOOKING_STATUS,
    CREATED_AT
FROM {{ ref('bronze_bookings') }}

{% if is_incremental() %}
    WHERE CREATED_AT > (
        SELECT COALESCE(MAX(CREATED_AT), '1900-01-01 00:00:00')
        FROM {{ this }}
    )
{% endif %}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY BOOKING_ID
    ORDER BY CREATED_AT DESC
) = 1
