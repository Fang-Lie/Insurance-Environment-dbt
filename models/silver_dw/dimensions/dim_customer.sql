
{{ config(
    materialized='table',
    alias='DIM_CUSTOMER'
) }}

WITH customers AS (

    SELECT *
    FROM {{ ref('slv_clean_customers') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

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
