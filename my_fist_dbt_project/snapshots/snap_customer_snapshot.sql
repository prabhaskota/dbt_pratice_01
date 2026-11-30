{% snapshot snapshot_test %}

{{
    config(
        target_schema='dbt',
        unique_key='id',
         strategy='check',
        check_cols=['name', 'city']
    )
}}

SELECT * FROM {{ source('raw_tables', 'customer_snapshort') }}

{% endsnapshot %}