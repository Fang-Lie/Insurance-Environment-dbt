
{{ config(
    materialized='table',
    alias='DIM_CUSTOMER_SCD2'
) }}

SELECT

    DBT_SCD_ID AS CUSTOMER_VERSION_SK,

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

    _FIVETRAN_DELETED AS IS_DELETED,

    DBT_VALID_FROM AS EFFECTIVE_FROM,

    DBT_VALID_TO AS EFFECTIVE_TO,

    CASE
        WHEN DBT_VALID_TO IS NULL
        THEN TRUE
        ELSE FALSE
    END AS IS_CURRENT,

    DBT_UPDATED_AT AS SNAPSHOT_UPDATED_AT,

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('snap_customer') }}
