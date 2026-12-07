
{{ config(
    materialized='table',
    alias='DIM_POLICY'
) }}

SELECT

    {{ generate_surrogate_key('POLICY', 'ID') }}
        AS POLICY_SK,

    ID AS POLICY_ID,

    _FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM {{ ref('slv_clean_policies') }}

WHERE _FIVETRAN_DELETED = FALSE
