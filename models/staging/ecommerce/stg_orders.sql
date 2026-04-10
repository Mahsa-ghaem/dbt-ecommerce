select
    order_id,
    customer_id,
    order_purchase_timestamp

from {{ source('ecommerce', 'orders') }}