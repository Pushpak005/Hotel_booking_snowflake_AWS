{{ 
  config(
        materialized = 'incremental',
        unique_key = 'listing_id'
   )
}}

SELECT
    LISTING_ID,
    HOST_ID,
    PROPERTY_TYPE,
    ROOM_TYPE,
    {{ trimmer('CITY') }} AS CITY,
    {{ trimmer('COUNTRY') }} AS COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,

    {{ tag('PRICE_PER_NIGHT') }} AS PRICE_PER_NIGHT_TAG,

    ROUND(PRICE_PER_NIGHT / NULLIF(ACCOMMODATES, 0), 2) AS PRICE_PER_PERSON,
    CREATED_AT
FROM {{ ref('bronze_listings') }}

{% if is_incremental() %}
    WHERE CREATED_AT > (
        SELECT COALESCE(MAX(CREATED_AT), '1900-01-01 00:00:00')
        FROM {{ this }}
    )
{% endif %}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY LISTING_ID
    ORDER BY CREATED_AT DESC
) = 1
