# fraud-dbt-snowflake

A learning project: a small fraud operations data mart built with dbt Core on Snowflake, using synthetic transaction data.

## Layers
- **raw** (bronze): `raw.transactions`, 100k synthetic transactions, kept exactly as received
- **staging** (silver): `stg_transactions`, a view that renames and casts columns
- **marts** (gold):
  - `fct_daily_fraud_by_type`: fraud count, fraud amount, and fraud rate per day per transaction type
  - `fct_transactions`: an incremental fact table that merges on `txn_id` and filters on `updated_at`, so edits to old rows and late arrivals are picked up

## Data quality tests
- `unique` and `not_null` on `txn_id`
- `not_null` on `account_id`
- `accepted_values` on `txn_type`
- A custom test that fraud rate stays between 0 and 1

## Things I tried
- Inserted a bad row and watched `dbt test` fail, then `dbt build` skip downstream models
- Compared incremental filters on event time versus `updated_at`, and saw why an event-time filter misses edits to old rows

## Run it
Set up a Snowflake connection in `~/.dbt/profiles.yml` (profile name `fraud_lab`), then:

    dbt build
    dbt docs generate && dbt docs serve
