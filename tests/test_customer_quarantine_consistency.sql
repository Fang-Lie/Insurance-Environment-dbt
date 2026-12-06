
SELECT *
FROM {{ ref('brz_customers') }}
WHERE
    is_quarantined IS NULL

    OR (
        is_quarantined = TRUE
        AND quarantine_failure_reason IS NULL
    )

    OR (
        is_quarantined = FALSE
        AND quarantine_failure_reason IS NOT NULL
    )
