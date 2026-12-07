{{ config(
    materialized='view',
    alias='COMPANIES'
) }}

SELECT *
FROM {{ ref('brz_companies') }}
WHERE IS_QUARANTINED = FALSE