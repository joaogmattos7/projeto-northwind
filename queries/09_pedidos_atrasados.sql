SELECT
    s.company_name,
    COUNT(*) AS pedidos_enviados,
    COUNT(*) FILTER (WHERE o.shipped_date > o.required_date) AS pedidos_atrasados,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE o.shipped_date > o.required_date) / COUNT(*),
        1
    ) AS pct_atrasados,
    ROUND(
        AVG(o.shipped_date - o.required_date)
            FILTER (WHERE o.shipped_date > o.required_date)::numeric,
        1
    ) AS atraso_medio_dias
FROM orders o
JOIN shippers s ON s.shipper_id = o.ship_via
WHERE o.shipped_date IS NOT NULL
GROUP BY s.company_name
ORDER BY pct_atrasados DESC;