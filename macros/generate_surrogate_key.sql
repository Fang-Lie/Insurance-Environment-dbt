
{% macro generate_surrogate_key(entity_name, column_name) %}

    SHA2(
        '{{ entity_name | upper }}' || '|' ||
        COALESCE(
            TO_VARCHAR({{ column_name }}),
            '_NULL_'
        ),
        256
    )

{% endmacro %}
