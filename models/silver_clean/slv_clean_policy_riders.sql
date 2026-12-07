{{ config(
    materialized='view',
    alias='POLICY_RIDERS'
) }}

SELECT *
FROM {{ ref('brz_policy_riders') }}
WHERE IS_QUARANTINED = FALSE