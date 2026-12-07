
{{ config(
    materialized='table',
    alias='DIM_BRANCH'
) }}

WITH branches AS (

    SELECT *
    FROM {{ ref('slv_clean_branches') }}
    WHERE _FIVETRAN_DELETED = FALSE

),

agencies AS (

    SELECT *
    FROM {{ ref('slv_clean_agencies') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

SELECT

    {{ generate_surrogate_key('BRANCH', 'b.ID') }}
        AS BRANCH_SK,

    b.ID AS BRANCH_ID,

    b.* EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    TRIM(a.NAME) AS AGENCY_NAME,

    b._FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM branches b

LEFT JOIN agencies a
    ON b.AGENCY_ID = a.ID
