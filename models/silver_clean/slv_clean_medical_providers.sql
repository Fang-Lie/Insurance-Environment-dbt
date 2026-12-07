{{ config(
    materialized='view',
    alias='MEDICAL_PROVIDERS'
) }}

SELECT *
FROM {{ ref('brz_medical_providers') }}
WHERE IS_QUARANTINED = FALSE