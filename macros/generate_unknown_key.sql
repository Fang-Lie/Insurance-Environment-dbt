
{% macro generate_unknown_key(entity_name) %}

    SHA2(
        '{{ entity_name | upper }}|UNKNOWN',
        256
    )

{% endmacro %}
