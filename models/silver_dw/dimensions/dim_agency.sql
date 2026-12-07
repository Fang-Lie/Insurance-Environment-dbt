
{{ config(
    materialized='table',
    alias='DIM_AGENCY'
) }}

SELECT

    {{ generate_surrogate_key('AGENCY', 'ID') }}
        AS AGENCY_SK,

    ID AS AGENCY_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_agencies') }}

WHERE _FIVETRAN_DELETED = FALSE
