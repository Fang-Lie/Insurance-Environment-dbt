
{{ config(
    materialized='table',
    alias='DIM_ADJUSTER'
) }}

SELECT

    {{ generate_surrogate_key('ADJUSTER', 'ID') }}
        AS ADJUSTER_SK,

    ID AS ADJUSTER_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_adjusters') }}

WHERE _FIVETRAN_DELETED = FALSE
