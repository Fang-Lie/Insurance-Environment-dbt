{{ config(
    materialized='view',
    alias='PROPERTIES'
) }}

SELECT *
FROM {{ ref('brz_properties') }}
WHERE IS_QUARANTINED = FALSE