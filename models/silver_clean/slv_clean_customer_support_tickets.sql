{{ config(
    materialized='view',
    alias='CUSTOMER_SUPPORT_TICKETS'
) }}

SELECT *
FROM {{ ref('brz_customer_support_tickets') }}
WHERE IS_QUARANTINED = FALSE