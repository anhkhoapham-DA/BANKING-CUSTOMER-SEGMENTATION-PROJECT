{{ config(materialized='view') }}

SELECT
    b.balance_date,
    b.account_number,
    b.debt_group,
    b.daily_balance_original_currency,
    b.daily_balance_local_currency,
    b.quarterly_average_balance_local_currency,
    b.annual_average_balance_local_currency,
    ao.as_of_date
FROM {{ ref('silver_loan_balance') }} AS b
CROSS JOIN {{ ref('gold_as_of_date') }} AS ao
WHERE b.balance_date = ao.as_of_date