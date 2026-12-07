{{ config(
    materialized='view',
    alias='RENEWALS'
) }}

SELECT *
FROM {{ ref('brz_renewals') }}
WHERE IS_QUARANTINED = FALSE