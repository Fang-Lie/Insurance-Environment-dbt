{{ config(
    materialized='view',
    alias='POLICIES'
) }}

SELECT *
FROM {{ ref('brz_policies') }}
WHERE IS_QUARANTINED = FALSE