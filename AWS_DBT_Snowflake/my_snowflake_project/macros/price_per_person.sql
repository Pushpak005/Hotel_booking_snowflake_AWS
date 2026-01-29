{% macro price_per_person(price_col, accommodates_col) %}
    ROUND({{ price_col }} / NULLIF({{ accommodates_col }}, 0), 2)
{% endmacro %}
