{{ config(
    materialized='view',
    alias='BRANCHES'
) }}

SELECT *
FROM {{ ref('brz_branches') }}
WHERE IS_QUARANTINED = FALSE