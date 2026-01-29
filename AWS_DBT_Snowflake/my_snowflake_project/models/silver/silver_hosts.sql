{{
  config(
    materialized = 'incremental',
    unique_key = 'host_id'
  )
}}

SELECT 
    HOST_ID,
    REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME,
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,

    CASE 
        WHEN RESPONSE_RATE > 95 THEN 'VERY GOOD'
        WHEN RESPONSE_RATE > 80 THEN 'GOOD'
        WHEN RESPONSE_RATE > 60 THEN 'AVERAGE'
        ELSE 'POOR'
    END AS RESPONSE_RATE_QUALITY,

    CREATED_AT
FROM {{ ref('bronze_hosts') }}

{% if is_incremental() %}
    WHERE CREATED_AT > (
        SELECT COALESCE(MAX(CREATED_AT), '1900-01-01 00:00:00')
        FROM {{ this }}
    )
{% endif %}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY HOST_ID
    ORDER BY CREATED_AT DESC
) = 1
