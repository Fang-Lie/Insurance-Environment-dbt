
{% macro quarantine_base(table_name) %}

WITH source_data AS (

    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY ID
        ) AS _dq_id_count

    FROM {{ source('landing', table_name) }}

),

validated AS (

    SELECT
        * EXCLUDE (_dq_id_count),

        NULLIF(
            ARRAY_TO_STRING(
                ARRAY_CONSTRUCT_COMPACT(
                    IFF(
                        ID IS NULL,
                        'NULL_PRIMARY_KEY',
                        NULL
                    ),
                    IFF(
                        ID IS NOT NULL
                        AND _dq_id_count > 1,
                        'DUPLICATE_PRIMARY_KEY',
                        NULL
                    )
                ),
                '; '
            ),
            ''
        ) AS quarantine_failure_reason

    FROM source_data

)

SELECT
    *,
    quarantine_failure_reason IS NOT NULL
        AS is_quarantined

FROM validated

{% endmacro %}
