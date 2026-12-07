{{ config(
    materialized='view',
    alias='POLICY_PLANS'
) }}

SELECT *
FROM {{ ref('brz_policy_plans') }}
WHERE IS_QUARANTINED = FALSE