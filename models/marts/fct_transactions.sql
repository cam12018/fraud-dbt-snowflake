{{ config(
    materialized='incremental',
    unique_key='txn_id'
) }}

select
    txn_id,
    account_id,
    txn_ts,
    amount,
    txn_type,
    is_fraud,
    updated_at
from {{ ref('stg_transactions') }}

{% if is_incremental() %}
where updated_at > (select max(updated_at) from {{ this }})
{% endif %}
