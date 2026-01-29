


SELECT * FROM AIRBNB.staging.listings



    WHERE CREATED_AT > (SELECT COALESCE( MAX(CREATED_AT), '1900-01-01 00:00:00') FROM AIRBNB.bronze.bronze_listings)
