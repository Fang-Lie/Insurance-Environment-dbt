
{% macro quarantine_base(table_name, extra_rules=[], input_relation=none) %}

WITH source_data AS (

    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY ID
        ) AS _dq_id_count

    FROM
        {% if input_relation is none %}
            {{ source('landing', table_name) }}
        {% else %}
            {{ input_relation }}
        {% endif %}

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

                    {% for rule in extra_rules %}

                    , IFF(
                        {{ rule['condition'] }},
                        '{{ rule["reason"] }}',
                        NULL
                    )

                    {% endfor %}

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
