CREATE VIEW dm.vw_receita_mensal AS
SELECT
ano,
mes,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_vendas
FROM dm.vw_vendas_analitica
GROUP BY ano, mes
ORDER BY ano, mes;