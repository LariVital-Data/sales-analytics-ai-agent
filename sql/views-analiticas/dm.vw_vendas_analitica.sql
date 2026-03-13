CREATE VIEW dm.vw_vendas_analitica AS
SELECT
t.data,
t.ano,
t.mes,
p.product_category_name,
f.valor_pago,
f.sk_cliente
FROM dm.fato_vendas f
JOIN dm.dim_produto p
ON f.sk_produto = p.sk_produto
JOIN dm.dim_tempo t
ON f.sk_tempo = t.sk_tempo;