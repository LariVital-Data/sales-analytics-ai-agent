# 📗 Dicionário de Dados  
## Data Mart de Vendas

---

## 📦 Schemas Existentes

- `stage` → Dados brutos
- `dm` → Data Mart analítico

---

## 🧱 Tabelas Stage

### stage.customers
| Campo | Tipo | Descrição |
|------|------|----------|
| customer_id | VARCHAR | Identificador do Cliente |
| customer_zip_code_prefix| INT | CEP do cliente |
| customer_city | VARCHAR | Cidade do cliente |
| customer_state | VARCHAR | Estado do cliente |

### stage.order_items

| Campo | Tipo | Descrição |
|------|------|----------|
| order_id | varchar | Identificador do pedido |
| order_item_id | interger | Identificador do item |
| product_id | varchar | Identificador do produto |
| seller_id | varchar | Identificador do Vendedor|
|shipping_limit_date | timestamp | Registro da data limite de envio do vendedor para que ele possa transferir o pedido para o parceiro logístico.|
| price | numeric | Valor do item |
| freight_value | numeric | Valor do frete |

---

### stage.orders

| Campo | Tipo | Descrição |
|------|------|----------|
| order_id | varchar | Identificador do pedido |
| customer_id | varchar | Identificador do cliente |
| order_purchase_timestamp | timestamp | Data da compra |
| order_status | varchar | Status do pedido |
|  order_approved_at | timestamp| Pagamentos Aprovados |
|  order_delivered_carrier_date | timestamp |Registro da publicação do pedido |
|  order_delivered_customer_date | timestamp | Registro de entrega dopedido ao cliente |
| order_estimated_delivery_date | timestamp | Registro de entrega estimada que foi informada ao cliente no momento da compra.| 

### stage.order_payments
| Campo | Tipo | Descrição |
|------|------|----------|
| order_id | VARCHAR | Identificador do pedido |
|  payment_sequential | INTEGER | Sequencial de pagamento |
|  payment_type | VARCHAR | Tipo de pagamento |
|  payment_installments | INTEGER | Parcelas escolhidas pelo cliente |
|  payment_value | NUMERIC | Valor do pagamento |

### stage.products
| Campo | Tipo | Descrição |
|------|------|----------|
| product_id | VARCHAR | Identificador do produto| 
|    product_category_name | VARCHAR | Categoria do produto |
|    product_name_lenght| INTEGER|
|    product_description_lenght| INTEGER|
|    product_photos_qty| INTEGER | Número de fotos |
|    product_weight_g | INTEGER | Peso do produto |
|    product_length_cm| INTEGER | comprimento do produto |
|    product_height_cm | INTEGER | Altura do produto |
|    product_width_cm | INTEGER | Largura do produto |

---

## 🧩 Dimensões

### dm.dim_cliente

| Campo | Tipo | 
|------|------|
| sk_cliente | int | 
| customer_unique_id | varchar | 
| customer_zip_code_prefix | 
| customer_city | varchar | 
| customer_state | varchar | 

---

### dm.dim_produto

| Campo | Tipo | 
|------|------|
| sk_produto | int | 
| product_id | varchar | 
| product_category_name | 
| dt_carga | timestamp |

---

### dm.dim_tempo

| Campo | Tipo | 
|------|------|
| sk_tempo | int | 
| data | date | 
| ano | int | 
| mes | int | 
| nome_mes | varchar | 
| trimestre | int | 

---

### dm.dim_pagamento

| Campo | Tipo |
|------|------|
| sk_pagamento | int | 
| payment_type | varchar | 

---

## 🧮 Fato

### dm.fato_vendas

| Campo | Tipo | 
|------|------|
| sk_cliente | int |
| sk_produto | int | 
| sk_tempo | int | 
| sk_pagamento | int | 
| order_id | varchar | 
| quantidade | int | 
| valor_item | numeric | 
| valor_frete | numeric | 
| valor_pago | numeric | 

---

## 👁️ Views

### dm.vw_vendas_analitica
```sql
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
```
 ### dm.vw_clientes_analitico
 ```sql
 CREATE OR REPLACE VIEW dm.vw_clientes_analitico AS
SELECT
    customer_id,
    customer_city,
    customer_state,
    COUNT(DISTINCT order_id) AS total_pedidos,
    SUM(valor_pago) AS faturamento,
    SUM(valor_pago) / COUNT(DISTINCT order_id) AS ticket_medio
FROM dm.vw_vendas
GROUP BY
    customer_id,
    customer_city,
    customer_state;
```

### dm.vw_produto_analitico
```sql
CREATE OR REPLACE VIEW dm.vw_produtos_analitico AS
SELECT
    COALESCE(product_category_name, 'Sem categoria') AS categoria,
    SUM(quantidade) AS quantidade_vendida,
    SUM(valor_pago) AS faturamento
FROM dm.vw_vendas
GROUP BY
    categoria
order by quantidade_vendida desc;
```

### dm.vw_pagamento_analitico
```sql
CREATE OR REPLACE VIEW dm.vw_pagamento_analitico AS
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_pedidos,
    SUM(valor_pago) AS faturamento
FROM dm.vw_vendas
GROUP BY
    payment_type;
```
 ### dm.vw_faturamento_periodo
 ```sql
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
```
### dm.vw_evolucao_vendas
```sql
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
```
### dm.vw_clientes_analitico
```sql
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
```
### dm.vw_receita_categoria
```sql
CREATE VIEW dm.vw_receita_categoria AS
SELECT
product_category_name,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_vendas
FROM dm.vw_vendas_analitica
GROUP BY product_category_name;
```
### dm.vw_receita_categoria_mensal
```sql
CREATE VIEW dm.vw_receita_categoria_mensal AS
SELECT
ano,
mes,
product_category_name,
SUM(valor_pago) AS receita_total
FROM dm.vw_vendas_analitica
GROUP BY ano, mes, product_category_name;
```
### dm.vw_receita_cliente
```sql
CREATE VIEW dm.vw_receita_cliente AS
SELECT
sk_cliente,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_compras
FROM dm.vw_vendas_analitica
GROUP BY sk_cliente;
```

### dm.vw_receita_mensal
```sql
CREATE VIEW dm.vw_receita_mensal AS
SELECT
ano,
mes,
SUM(valor_pago) AS receita_total,
COUNT(*) AS qtd_vendas
FROM dm.vw_vendas_analitica
GROUP BY ano, mes
ORDER BY ano, mes;
```
### dm.vw_vendas_analitica
```sql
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
```


