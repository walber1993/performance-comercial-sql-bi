SELECT
    p.product_category_name as categoria,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS receita_total,
    ROUND(
        SUM(oi.price + oi.freight_value) /
        COUNT(DISTINCT o.order_id), 2
    ) AS ticket_medio
FROM tb_orders o
JOIN tb_order_items oi 
    ON o.order_id = oi.order_id
JOIN tb_products p 
    ON oi.product_id = p.product_id
WHERE order_status = 'delivered'
    AND p.product_category_name IS NOT NULL
GROUP BY categoria
ORDER BY receita_total DESC