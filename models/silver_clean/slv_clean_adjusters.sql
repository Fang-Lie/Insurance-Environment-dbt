{{ config(
    materialized='view',
    alias='ADJUSTERS'
) }}

SELECT *
FROM {{ ref('brz_adjusters') }}
WHERE IS_QUARANTINED = FALSE