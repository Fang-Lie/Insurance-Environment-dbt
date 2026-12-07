{{ config(
    materialized='view',
    alias='UNDERWRITERS'
) }}

SELECT *
FROM {{ ref('brz_underwriters') }}
WHERE IS_QUARANTINED = FALSE