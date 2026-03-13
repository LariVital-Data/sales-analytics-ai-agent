CREATE VIEW dm.vw_receita_categoria_mensal AS
SELECT
ano,
mes,
product_category_name,
SUM(valor_pago) AS receita_total
FROM dm.vw_vendas_analitica
GROUP BY ano, mes, product_category_name;