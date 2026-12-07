
{{ config(
    materialized='table',
    alias='DIM_UNDERWRITER'
) }}

SELECT

    {{ generate_surrogate_key('UNDERWRITER', 'ID') }}
        AS UNDERWRITER_SK,

    ID AS UNDERWRITER_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_underwriters') }}

WHERE _FIVETRAN_DELETED = FALSE
