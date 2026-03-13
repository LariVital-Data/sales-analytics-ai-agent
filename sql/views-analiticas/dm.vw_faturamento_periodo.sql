CREATE OR REPLACE VIEW dm.vw_faturamento_periodo AS 
SELECT
    ano,
    mes,
    nome_mes,
    trimestre,
    SUM(valor_pago) AS faturamento
FROM dm.vw_vendas
GROUP BY
    ano, mes, nome_mes, trimestre
ORDER BY
    ano, mes;

