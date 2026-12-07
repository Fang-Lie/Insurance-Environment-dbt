
{{ config(
    materialized='table',
    alias='DIM_PRODUCT'
) }}

WITH plans AS (

    SELECT *
    FROM {{ ref('slv_clean_policy_plans') }}
    WHERE _FIVETRAN_DELETED = FALSE

),

categories AS (

    SELECT *
    FROM {{ ref('slv_clean_policy_categories') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

SELECT

    {{ generate_surrogate_key('PRODUCT', 'p.ID') }}
        AS PRODUCT_SK,

    p.ID AS PRODUCT_ID,

    TRIM(p.NAME) AS PRODUCT_NAME,

    p.CATEGORY_ID AS CATEGORY_ID,

    TRIM(c.NAME) AS CATEGORY_NAME,

    p._FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM plans p

LEFT JOIN categories c
    ON p.CATEGORY_ID = c.ID
