select
    txn_id,
    account_id,
    txn_ts,
    amount,
    txn_type,
    is_fraud::boolean as is_fraud,
    updated_at
from {{ source('raw', 'transactions') }}
