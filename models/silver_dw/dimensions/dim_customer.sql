
{{ config(
    materialized='table',
    alias='DIM_CUSTOMER'
) }}

WITH customers AS (

    SELECT *
    FROM {{ ref('slv_clean_customers') }}
    WHERE _FIVETRAN_DELETED = FALSE

),

customer_dimension AS (

    SELECT

        {{ generate_surrogate_key('CUSTOMER', 'ID') }}
            AS CUSTOMER_SK,

        ID AS CUSTOMER_ID,

        TRIM(FIRST_NAME) AS FIRST_NAME,

        TRIM(LAST_NAME) AS LAST_NAME,

        TRIM(
            COALESCE(FIRST_NAME, '') || ' ' ||
            COALESCE(LAST_NAME, '')
        ) AS FULL_NAME,

        UPPER(TRIM(GENDER)) AS GENDER,

        LOWER(TRIM(EMAIL)) AS EMAIL,

        PHONE,

        DATE_OF_BIRTH,

        ADDRESS_ID,

        _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

        CURRENT_TIMESTAMP() AS DW_LOADED_AT

    FROM customers

),

unknown_member AS (

    SELECT

        {{ generate_unknown_key('CUSTOMER') }}
            AS CUSTOMER_SK,

        -1 AS CUSTOMER_ID,

        'Unknown' AS FIRST_NAME,

        'Unknown' AS LAST_NAME,

        'Unknown Customer' AS FULL_NAME,

        'UNKNOWN' AS GENDER,

        NULL AS EMAIL,

        NULL AS PHONE,

        NULL AS DATE_OF_BIRTH,

        NULL AS ADDRESS_ID,

        NULL AS SOURCE_SYNCED_AT,

        CURRENT_TIMESTAMP() AS DW_LOADED_AT

)

SELECT *
FROM customer_dimension

UNION ALL

SELECT *
FROM unknown_member
