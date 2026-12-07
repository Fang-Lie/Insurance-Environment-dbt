
{% macro append_unknown_member(
    cte_name,
    entity_name,
    sk_column,
    id_column
) %}

SELECT *
FROM {{ cte_name }}

UNION ALL

SELECT
    * REPLACE (
        {{ generate_unknown_key(entity_name) }}
            AS {{ sk_column }},

        -1 AS {{ id_column }}
    )

FROM (

    SELECT *
    FROM {{ cte_name }}
    WHERE FALSE

    UNION ALL

    SELECT *
    FROM {{ cte_name }}
    LIMIT 1

) template_row

{% endmacro %}
