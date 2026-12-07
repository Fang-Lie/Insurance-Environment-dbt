SELECT
    COUNT(*) AS UNKNOWN_MEMBER_COUNT

FROM {{ ref('dim_customer') }}

WHERE CUSTOMER_SK =
    {{ generate_unknown_key('CUSTOMER') }}

HAVING COUNT(*) != 1
