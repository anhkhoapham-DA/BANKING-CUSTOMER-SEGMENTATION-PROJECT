{{ config(materialized='table') }}

WITH product_base AS (
    SELECT a.customer_id, a.product_id
    FROM {{ ref('silver_loan_account') }} AS a
    WHERE a.product_id IS NOT NULL
      AND EXISTS (
          SELECT 1 FROM {{ ref('silver_loan_balance') }} AS b
          WHERE b.account_number = a.account_number
      )

    UNION

    SELECT a.customer_id, a.product_id
    FROM {{ ref('silver_deposit_account') }} AS a
    WHERE a.product_id IS NOT NULL
      AND EXISTS (
          SELECT 1 FROM {{ ref('silver_deposit_balance') }} AS b
          WHERE b.account_number = a.account_number
      )
)

SELECT
    pb.customer_id,
    pb.product_id,
    p.product_group
FROM product_base AS pb
LEFT JOIN {{ ref('silver_product') }} AS p
    ON pb.product_id = p.product_id