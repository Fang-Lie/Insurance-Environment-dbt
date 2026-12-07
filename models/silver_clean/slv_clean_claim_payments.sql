{{ config(
    materialized='view',
    alias='CLAIM_PAYMENTS'
) }}

SELECT *
FROM {{ ref('brz_claim_payments') }}
WHERE IS_QUARANTINED = FALSE