select
    date_trunc('month', order_purchase_timestamp) as order_month,
    sum(price + freight_value) as total_revenue,
    count(distinct order_id) as total_orders

from {{ ref('fct_order_items') }}

group by 1
order by 1