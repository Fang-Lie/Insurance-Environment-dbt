
{{ config(
    materialized='table',
    alias='DIM_COMPANY'
) }}

WITH companies AS (

    SELECT *
    FROM {{ ref('slv_clean_companies') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

SELECT

    {{ generate_surrogate_key('COMPANY', 'ID') }}
        AS COMPANY_SK,

    ID AS COMPANY_ID,

    TRIM(NAME) AS COMPANY_NAME,

    TRIM(WEBSITE) AS WEBSITE,

    TRIM(PHONE) AS PHONE,

    TRIM(TAX_IDENTIFIER) AS TAX_IDENTIFIER,

    LOWER(TRIM(EMAIL)) AS EMAIL,

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM companies
