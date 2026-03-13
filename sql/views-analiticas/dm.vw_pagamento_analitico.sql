CREATE OR REPLACE VIEW dm.vw_pagamento_analitico AS
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_pedidos,
    SUM(valor_pago) AS faturamento
FROM dm.vw_vendas
GROUP BY
    payment_type;
