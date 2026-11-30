{% macro  uppername(column_name) %}

CASE 
 WHEN LOWER(TRIM{{column_name}})
 IN ()