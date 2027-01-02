{{ config(materialized='table') }}

WITH account_staff AS (
    SELECT customer_id, staff_id FROM {{ ref('silver_loan_account') }}
    UNION
    SELECT customer_id, staff_id FROM {{ ref('silver_deposit_account') }}
)

SELECT
    a.customer_id,
    s.staff_name,
    a.staff_id,
    s.department_name,
    s.gender,
    s.job_title
FROM account_staff AS a
LEFT JOIN {{ ref('silver_staff') }} AS s
    ON a.staff_id = s.staff_id