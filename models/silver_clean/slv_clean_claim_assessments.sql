{{ config(
    materialized='view',
    alias='CLAIM_ASSESSMENTS'
) }}

SELECT *
FROM {{ ref('brz_claim_assessments') }}
WHERE IS_QUARANTINED = FALSE