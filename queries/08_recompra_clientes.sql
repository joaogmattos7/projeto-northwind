WITH pedidos_com_anterior AS (
    SELECT
        customer_id,
        order_date,
        LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS pedido_anterior
    FROM orders
),

intervalos AS (
    SELECT
        customer_id,
        order_date,
        pedido_anterior,
        order_date - pedido_anterior AS dias_desde_anterior
    FROM pedidos_com_anterior
)

SELECT
    customer_id,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(dias_desde_anterior)::numeric, 1) AS media_dias_entre_pedidos
FROM intervalos
GROUP BY customer_id
ORDER BY customer_id;