select
    customer_id,
    count(distinct order_id) as total_orders,
    sum(price + freight_value) as total_revenue

from {{ ref('fct_order_items') }}

group by customer_id   