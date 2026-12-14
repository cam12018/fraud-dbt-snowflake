{{ config(materialized='table') }}

select
    date_trunc('day', txn_ts)::date as txn_date,
    txn_type,
    count(*) as txn_count,
    count_if(is_fraud) as fraud_count,
    sum(iff(is_fraud, amount, 0)) as fraud_amount,
    round(fraud_count / txn_count, 4) as fraud_rate
from {{ ref('stg_transactions') }}
group by 1, 2