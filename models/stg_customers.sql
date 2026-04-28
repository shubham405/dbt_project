SELECT 
    id AS customer_id,
    name,
    city
FROM {{ ref('customers') }}