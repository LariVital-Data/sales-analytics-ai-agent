CREATE VIEW dm.vw_receita_categoria AS
SELECT
product_category_name,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_vendas
FROM dm.vw_vendas_analitica
GROUP BY product_category_name;