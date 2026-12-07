{{ config(
    materialized='view',
    alias='CLAIMS'
) }}

SELECT *
FROM {{ ref('brz_claims') }}
WHERE IS_QUARANTINED = FALSE