{{ config(
    materialized='view',
    alias='REINSURANCE_CLAIMS'
) }}

SELECT *
FROM {{ ref('brz_reinsurance_claims') }}
WHERE IS_QUARANTINED = FALSE