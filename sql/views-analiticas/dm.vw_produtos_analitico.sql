CREATE OR REPLACE VIEW dm.vw_produtos_analitico AS
SELECT
    COALESCE(product_category_name, 'Sem categoria') AS categoria,
    SUM(quantidade) AS quantidade_vendida,
    SUM(valor_pago) AS faturamento
FROM dm.vw_vendas
GROUP BY
    categoria;


