
{{ config(
    materialized='table',
    alias='DIM_AGENT_SCD2'
) }}

SELECT

    DBT_SCD_ID AS AGENT_VERSION_SK,

    {{ generate_surrogate_key('AGENT', 'ID') }}
        AS AGENT_SK,

    ID AS AGENT_ID,

    * EXCLUDE (
        ID,
        IS_QUARANTINED,
        QUARANTINE_FAILURE_REASON,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED,
        DBT_SCD_ID,
        DBT_VALID_FROM,
        DBT_VALID_TO,
        DBT_UPDATED_AT
    ),

    _FIVETRAN_DELETED AS IS_DELETED,

    DBT_VALID_FROM AS EFFECTIVE_FROM,

    DBT_VALID_TO AS EFFECTIVE_TO,

    CASE
        WHEN DBT_VALID_TO IS NULL
        THEN TRUE
        ELSE FALSE
    END AS IS_CURRENT,

    DBT_UPDATED_AT AS SNAPSHOT_UPDATED_AT,

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('snap_agent') }}
