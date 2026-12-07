{% test unknown_member(model, column_name, entity_name) %}

SELECT
    COUNT(*) AS UNKNOWN_MEMBER_COUNT

FROM {{ model }}

WHERE {{ column_name }} =
    {{ generate_unknown_key(entity_name) }}

HAVING COUNT(*) != 1

{% endtest %}
