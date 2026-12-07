WITH agent_history AS (

    SELECT
        AGENT_ID,
        EFFECTIVE_FROM,
        EFFECTIVE_TO,

        LEAD(EFFECTIVE_FROM) OVER (
            PARTITION BY AGENT_ID
            ORDER BY EFFECTIVE_FROM,
                     AGENT_VERSION_SK
        ) AS NEXT_EFFECTIVE_FROM

    FROM {{ ref('dim_agent_scd2') }}

)

SELECT *
FROM agent_history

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
