{{ config(
    materialized='view',
    alias='BENEFICIARIES'
) }}

SELECT *
FROM {{ ref('brz_beneficiaries') }}
WHERE IS_QUARANTINED = FALSE