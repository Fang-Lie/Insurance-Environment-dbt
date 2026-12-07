{{ config(
    materialized='view',
    alias='VEHICLES'
) }}

SELECT *
FROM {{ ref('brz_vehicles') }}
WHERE IS_QUARANTINED = FALSE