{{ config(
    materialized='view',
    alias='CLAIM_DOCUMENTS'
) }}

SELECT *
FROM {{ ref('brz_claim_documents') }}
WHERE IS_QUARANTINED = FALSE