{{ config(
    materialized='view',
    alias='MEDICAL_TREATMENTS'
) }}

SELECT *
FROM {{ ref('brz_medical_treatments') }}
WHERE IS_QUARANTINED = FALSE