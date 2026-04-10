select
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    o.order_purchase_timestamp,
    oi.product_id,
    oi.seller_id,
    oi.price,
    oi.freight_value,
    p.product_category_name,
    p.product_weight_g

from {{ ref('stg_order_items') }} as oi
left join {{ ref('stg_orders') }} as o
    on oi.order_id = o.order_id
left join {{ ref('stg_products') }} as p
    on oi.product_id = p.product_id