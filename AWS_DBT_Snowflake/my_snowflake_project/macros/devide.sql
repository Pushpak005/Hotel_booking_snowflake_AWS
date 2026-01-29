{% macro divide(a, b, precision) %}
    ROUND( {{ a }} / NULLIF({{ b }}, 0), {{ precision }} )
{% endmacro %}
