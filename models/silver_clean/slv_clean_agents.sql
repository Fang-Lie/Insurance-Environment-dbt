{{ config(
    materialized='view',
    alias='AGENTS'
) }}

SELECT *
FROM {{ ref('brz_agents') }}
WHERE IS_QUARANTINED = FALSE