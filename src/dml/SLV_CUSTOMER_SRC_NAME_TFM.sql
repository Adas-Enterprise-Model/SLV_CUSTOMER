select 
        customer_id,

        -- Combine first, middle and last name
        INITCAP(
            CONCAT_WS(' ',
                NULLIF(TRIM(first_name), ''),
                NULLIF(TRIM(middle_name), ''),
                NULLIF(TRIM(last_name), '')
            )
        ) AS customer_name,

        -- Convert email to lowercase and empty values to NULL
        NULLIF(LOWER(TRIM(email)), '') AS email,

        -- Remove spaces and convert empty mobile values to NULL
        NULLIF(TRIM(mobile), '') AS mobile,

        -- Standardize gender values
        CASE
            WHEN UPPER(TRIM(gender)) IN ('M', 'MALE')
                THEN 'MALE'
            WHEN UPPER(TRIM(gender)) IN ('F', 'FEMALE')
                THEN 'FEMALE'
            ELSE NULLIF(UPPER(TRIM(gender)), '')
        END AS gender,

        -- Convert date fields into DATE format
        CAST(date_of_birth AS DATE) AS date_of_birth,
        CAST(created_date AS DATE) AS created_date,
        CAST(updated_date AS DATE) AS updated_date

from stream({ada_silver}.STG_SRC_NAME_SLV_CUSTOMER_APPND);
