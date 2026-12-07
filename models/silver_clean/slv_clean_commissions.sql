{{ config(
    materialized='view',
    alias='COMMISSIONS'
) }}

SELECT *
FROM {{ ref('brz_commissions') }}
WHERE IS_QUARANTINED = FALSE