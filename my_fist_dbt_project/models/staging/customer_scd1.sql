
{{
      config
    (
        materialized='table',


    )
}}
-- Using CTE to add created_at column

-- with curomerSCD1 as 
-- (

--     select
    
--     from {{source('raw_tables','customer_snapshort')}}

-- )
  

    select
    *,
    current_timestamp() AS Inserted_timeStamp

    from {{source('raw_tables','customer_snapshort')}}


