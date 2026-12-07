
{{ config(
    materialized='table',
    alias='DIM_PROPERTY'
) }}

SELECT

    {{ generate_surrogate_key('PROPERTY', 'ID') }}
        AS PROPERTY_SK,

    ID AS PROPERTY_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_properties') }}

WHERE _FIVETRAN_DELETED = FALSE
