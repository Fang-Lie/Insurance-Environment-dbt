{{ config(
    materialized='view',
    alias='QUARANTINE_TEST_CUSTOMERS_RESULT',
    schema='DBT_MBOYSAN',
    tags=['quarantine_demo']
) }}

{{ quarantine_base(
    'customers',
    customer_quarantine_rules(),
    ref('quarantine_test_customers')
) }}
