SELECT 
amount
FROM {{source('raw_tables','orders')}}
where amount <= 0