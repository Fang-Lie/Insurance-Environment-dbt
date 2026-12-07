{{ config(
    materialized='view',
    alias='INVOICES'
) }}

SELECT *
FROM {{ ref('brz_invoices') }}
WHERE IS_QUARANTINED = FALSE