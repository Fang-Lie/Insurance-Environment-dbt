{{ config(
    materialized='view',
    alias='AGENCIES'
) }}

SELECT *
FROM {{ ref('brz_agencies') }}
WHERE IS_QUARANTINED = FALSE