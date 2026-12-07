{{ config(
    materialized='view',
    alias='UNDERWRITING_ASSESSMENTS'
) }}

SELECT *
FROM {{ ref('brz_underwriting_assessments') }}
WHERE IS_QUARANTINED = FALSE