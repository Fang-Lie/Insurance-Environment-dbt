{{ config(
    materialized='view',
    alias='REINSURANCE_CONTRACTS'
) }}

SELECT *
FROM {{ ref('brz_reinsurance_contracts') }}
WHERE IS_QUARANTINED = FALSE