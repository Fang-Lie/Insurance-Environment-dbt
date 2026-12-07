{{ config(
    materialized='view',
    alias='PAYMENTS'
) }}

SELECT *
FROM {{ ref('brz_payments') }}
WHERE IS_QUARANTINED = FALSE