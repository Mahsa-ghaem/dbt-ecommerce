select
    customer_id

from {{ source('ecommerce', 'customers') }}