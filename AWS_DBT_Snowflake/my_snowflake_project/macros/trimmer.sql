{% macro trimmer(column_name) %}
    TRIM(UPPER({{ column_name }}))
{% endmacro %}
