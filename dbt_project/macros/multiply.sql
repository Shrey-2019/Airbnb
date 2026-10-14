{% macro multiply(x, y, p) %}
    round({{x}} * {{y}}, {{p}})
  
{% endmacro %}