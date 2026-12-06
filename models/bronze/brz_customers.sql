
{{ config(
    materialized='table',
    alias='CUSTOMERS'
) }}

{{ quarantine_base('customers') }}
