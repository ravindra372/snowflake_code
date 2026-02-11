{{ config(materialized='ephemeral') }}

WITH tb1 as(
    select
    id as customer_id,
    first_name,
    last_name
    from {{source('ravi','customer_data')}})
select * from tb1
