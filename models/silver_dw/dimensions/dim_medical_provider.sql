
{{ config(
    materialized='table',
    alias='DIM_MEDICAL_PROVIDER'
) }}

SELECT

    {{ generate_surrogate_key('MEDICAL_PROVIDER', 'ID') }}
        AS MEDICAL_PROVIDER_SK,

    ID AS MEDICAL_PROVIDER_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED
    ),

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_medical_providers') }}

WHERE _FIVETRAN_DELETED = FALSE
