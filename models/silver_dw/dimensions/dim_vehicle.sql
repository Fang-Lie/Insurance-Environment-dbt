
{{ config(
    materialized='table',
    alias='DIM_VEHICLE'
) }}

WITH vehicles AS (

    SELECT *
    FROM {{ ref('slv_clean_vehicles') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

SELECT

    {{ generate_surrogate_key('VEHICLE', 'ID') }}
        AS VEHICLE_SK,

    ID AS VEHICLE_ID,

    UPPER(TRIM(VIN)) AS VIN,

    UPPER(TRIM(MAKE)) AS MAKE,

    TRIM(MODEL) AS MODEL,

    YEAR AS MODEL_YEAR,

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM vehicles
