{{ config(materialized='ephemeral') }}

WITH tb1 as(
    select
    id ,
    first_name,
    last_name
    from {{source('ravi','customer_data')}})
select * from tb1
