SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS ano_mes,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    ROUND(SUM(i.price + i.freight_value), 2) AS receita_total,
    ROUND(
        SUM(i.price + i.freight_value) / COUNT(DISTINCT o.order_id),
    2) AS ticket_medio
FROM tb_orders o
JOIN tb_order_items i 
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY ano_mes
ORDER BY ano_mes