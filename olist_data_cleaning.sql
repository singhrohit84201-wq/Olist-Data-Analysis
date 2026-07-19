SELECT 
    -- 1. Order Basics
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp,
    
    -- 2. Customer Location
    UPPER(REGEXP_REPLACE(NORMALIZE(c.customer_city, NFD), r'\pM', '')) AS customer_city,
    UPPER(c.customer_state) AS customer_state,
    
    -- 3. Product & Pricing Details
    i.product_id,
    i.price,
    i.freight_value,
    
    -- 4. English Product Category
    pt.string_field_1 AS product_category,
    
    -- 5. Payment Info
    p.payment_type,
    p.payment_value

FROM `calm-segment-502911-f7.brazilian_ecommerce.orders_dataset` AS o

-- Join to get Customer Location
LEFT JOIN `calm-segment-502911-f7.brazilian_ecommerce.customers_dataset` AS c
    ON o.customer_id = c.customer_id

-- Join to get Items in the order
LEFT JOIN `calm-segment-502911-f7.brazilian_ecommerce.items_dataset` AS i
    ON o.order_id = i.order_id

-- Join to get the Portuguese Product Name
LEFT JOIN `calm-segment-502911-f7.brazilian_ecommerce.products_dataset` AS pr
    ON i.product_id = pr.product_id

-- Join to Translate to English
LEFT JOIN `calm-segment-502911-f7.brazilian_ecommerce.product_translation` AS pt
    ON pr.product_category_name = pt.string_field_0

-- Join to get Payment Data
LEFT JOIN `calm-segment-502911-f7.brazilian_ecommerce.payment_dataset` AS p
    ON o.order_id = p.order_id

-- Filtering out the dirty data found during Excel profiling
WHERE o.order_status != 'canceled'
  AND p.payment_type != 'not_defined'