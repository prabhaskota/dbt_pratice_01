{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='merge',
        tblproperties={'delta.feature.allowColumnDefaults': 'supported'}
    )
}}


    select 
     order_id,
    customer_id,
    amount,
    updated_at
    from {{ source('raw_tables','incremental_orders')}}

    {% if is_incremental() %}

        where updated_at>=(select max(updated_at) - interval 60 minutes from {{ this }})

    {% endif %}

