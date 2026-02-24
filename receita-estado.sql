SELECT
    c.customer_state AS estado,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value),2) AS receita_total,
    ROUND(
        SUM(oi.price + oi.freight_value) / 
        COUNT(DISTINCT o.order_id), 2
    ) AS ticket_medio
FROM tb_orders o 
JOIN tb_order_items oi 
    ON o.order_id = oi.order_id
JOIN tb_customers c 
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY estado
ORDER BY receita_total DESC 