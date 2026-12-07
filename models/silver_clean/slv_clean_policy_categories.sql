{{ config(
    materialized='view',
    alias='POLICY_CATEGORIES'
) }}

SELECT *
FROM {{ ref('brz_policy_categories') }}
WHERE IS_QUARANTINED = FALSE