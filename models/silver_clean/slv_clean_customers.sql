{{ config(
    materialized='view',
    schema='SILVER_CLEAN',
    alias='CUSTOMERS'
) }}

SELECT *
FROM {{ ref('brz_customers') }}
WHERE IS_QUARANTINED = FALSE
