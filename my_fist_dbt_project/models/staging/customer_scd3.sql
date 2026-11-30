{{
       config
    (
        materialized='table'
    )

}}

 with customerSCD3 as
    (
        SELECT 
        id,
        name,
        city as current_city,
        LAG(city) OVER( partition by id order by dbt_valid_from ) as Previous_city,
        dbt_valid_from AS city_changed_at,
        dbt_valid_to
        FROM {{ ref('snapshot_test')}} 
    )
    select 
    *
    from customerSCD3
    WHERE dbt_valid_to IS NULL