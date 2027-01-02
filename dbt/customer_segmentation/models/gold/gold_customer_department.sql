{{ config(materialized='table') }}

WITH account_department AS (
    SELECT customer_id, department_id FROM {{ ref('silver_loan_account') }}
    UNION
    SELECT customer_id, department_id FROM {{ ref('silver_deposit_account') }}
)

SELECT
    a.customer_id,
    a.department_id,
    d.department_name
FROM account_department AS a
LEFT JOIN {{ ref('silver_department') }} AS d
    ON a.department_id = d.department_id