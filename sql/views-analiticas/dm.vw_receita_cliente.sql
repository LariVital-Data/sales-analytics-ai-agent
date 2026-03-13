CREATE VIEW dm.vw_receita_cliente AS
SELECT
sk_cliente,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_compras
FROM dm.vw_vendas_analitica
GROUP BY sk_cliente;