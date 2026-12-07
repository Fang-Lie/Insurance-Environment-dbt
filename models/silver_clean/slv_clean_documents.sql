{{ config(
    materialized='view',
    alias='DOCUMENTS'
) }}

SELECT *
FROM {{ ref('brz_documents') }}
WHERE IS_QUARANTINED = FALSE