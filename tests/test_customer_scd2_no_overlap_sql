
WITH customer_history AS (

    SELECT
        CUSTOMER_ID,
        EFFECTIVE_FROM,
        EFFECTIVE_TO,

        LEAD(EFFECTIVE_FROM) OVER (
            PARTITION BY CUSTOMER_ID
            ORDER BY EFFECTIVE_FROM,
                     CUSTOMER_VERSION_SK
        ) AS NEXT_EFFECTIVE_FROM

    FROM {{ ref('dim_customer_scd2') }}

)

SELECT *
FROM customer_history

WHERE (
    NEXT_EFFECTIVE_FROM IS NOT NULL
    AND (
        EFFECTIVE_TO IS NULL
        OR EFFECTIVE_TO > NEXT_EFFECTIVE_FROM
    )
)
OR (
    EFFECTIVE_TO IS NOT NULL
    AND EFFECTIVE_TO <= EFFECTIVE_FROM
)
