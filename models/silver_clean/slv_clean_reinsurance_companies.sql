{{ config(
    materialized='view',
    alias='REINSURANCE_COMPANIES'
) }}

SELECT *
FROM {{ ref('brz_reinsurance_companies') }}
WHERE IS_QUARANTINED = FALSE