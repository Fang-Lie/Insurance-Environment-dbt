{{ config(
    materialized='view',
    alias='ADDRESSES'
) }}

SELECT *
FROM {{ ref('brz_addresses') }}
WHERE IS_QUARANTINED = FALSE