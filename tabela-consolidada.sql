SELECT
    DATE(strftime('%Y-%m-01', o.order_purchase_timestamp)) AS data_mes,
    strftime('%Y', o.order_purchase_timestamp) AS ano,
    strftime('%m', o.order_purchase_timestamp) AS mes,
    c.customer_state AS estado,
    p.product_category_name AS categoria,
    
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    
    ROUND(SUM(oi.price + oi.freight_value), 2) AS receita_total,
    
    ROUND(
        SUM(oi.price + oi.freight_value) 
        / COUNT(DISTINCT o.order_id),
    2) AS ticket_medio

FROM tb_orders o

JOIN tb_order_items oi
    ON o.order_id = oi.order_id

JOIN tb_products p
    ON oi.product_id = p.product_id

JOIN tb_customers c
    ON o.customer_id = c.customer_id

WHERE 
    o.order_status = 'delivered'
    AND p.product_category_name IS NOT NULL

GROUP BY
    data_mes,
    ano,
    mes,
    estado,
    categoria

ORDER BY
    data_mes,
    receita_total DESC;