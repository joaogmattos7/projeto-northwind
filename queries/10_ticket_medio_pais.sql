SELECT
    c.country,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2) AS receita_total,
    ROUND(
        SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric
        / COUNT(DISTINCT o.order_id),
        2
    ) AS ticket_medio
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_details od ON od.order_id = o.order_id
GROUP BY c.country
ORDER BY ticket_medio DESC;