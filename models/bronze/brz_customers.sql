
{{ config(
    materialized='table',
    alias='CUSTOMERS'
) }}

{{ quarantine_base(
    'customers',
    customer_quarantine_rules()
) }}
