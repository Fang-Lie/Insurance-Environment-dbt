
{% macro customer_quarantine_rules() %}

    {{ return([
        {
            "condition": "EMAIL IS NOT NULL AND NOT REGEXP_LIKE(EMAIL, '^[^@ ]+@[^@ ]+[.][^@ ]+$')",
            "reason": "INVALID_EMAIL"
        },
        {
            "condition": "DATE_OF_BIRTH > CURRENT_DATE()",
            "reason": "FUTURE_DATE_OF_BIRTH"
        }
    ]) }}

{% endmacro %}
