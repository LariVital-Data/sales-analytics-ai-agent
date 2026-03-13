CREATE OR REPLACE VIEW dm.vw_evolucao_vendas AS
SELECT
    ano,
    mes,
    COUNT(DISTINCT order_id) AS total_pedidos,
    SUM(valor_pago) AS faturamento,
    SUM(valor_pago) / COUNT(DISTINCT order_id) AS ticket_medio
FROM dm.vw_vendas
GROUP BY
    ano, mes
ORDER BY
    ano, mes;
