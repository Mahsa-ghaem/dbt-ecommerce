select
    product_id,
    product_category_name,
    count(distinct order_id) as total_orders,
    sum(price + freight_value) as total_revenue

from {{ ref('fct_order_items') }}

group by product_id, product_category_name   