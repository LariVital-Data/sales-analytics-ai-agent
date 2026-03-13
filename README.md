# 📊 Analytics Pipeline + Agente de IA para Consulta de Dados

![Demo do agente](/docs/demo_agente.gif)

```
Demonstração do agente respondendo perguntas sobre dados de vendas em linguagem natural via Telegram.
```
Projeto de engenharia e análise de dados que constrói um **pipeline analítico** completo, desde a ingestão de dados até o consumo via **dashboard BI e consulta em linguagem natural através de um agente de IA.**

O objetivo é demonstrar como dados podem ser transformados em **insights acessíveis tanto por dashboards quanto por interfaces conversacionais.**

## 🎯 Objetivos do Projeto

* Construir um pipeline de dados analítico

* Aplicar modelagem dimensional (Star Schema)

* Criar ETL para transformação e organização dos dados

* Desenvolver views analíticas para consumo

* Criar um dashboard analítico

* Permitir consulta de dados usando linguagem natural com IA

## 🏗️ Arquitetura Geral
```
Fonte de Dados (CSV - Kaggle) 
        ↓
 Stage (PostgreSQL) 
        ↓
 ETL (Pentaho Data Integration) 
        ↓ 
 Data Mart (Star Schema) 
        ↓ 
 Views Analíticas 
        ↓ 
Consumo 
    ├─ Dashboard BI 
    └─ Agente de IA (consulta em linguagem natural)
```

## ## 🛠️ Tecnologias Utilizadas
| Camada | Tecnologia | 
|--------|-------------|
| Fonte de Dados| Kaggle(CSV)
| Banco de Dados | PostgreSQL |
| ETL | Pentaho Data Integration (PDI)
| Modelagem | Star Schema |
| Consumo | Power BI |
| Interface Conversacional | N8N + GPT + Telegram |

## 📐 Modelagem de Dados

O Data Mart foi modelado utilizando **Star Schema**, com uma tabela fato central e múltiplas dimensões.

**Tabela Fato**

* fato_vendas

**Dimensões**

* dim_cliente

* dim_produto

* dim_tempo

* dim_pagamento

Essa modelagem permite:

* consultas analíticas eficientes

* semântica clara para análise

* facilidade na geração automática de SQL por agentes de IA

## ⚙️ Pipeline de Dados

O pipeline é composto pelas seguintes etapas:

1 - Ingestão de dados brutos (CSV) para a camada **stage**

2 - Processamento ETL utilizando **Pentaho PDI**

3 - Carga das **tabelas dimensão**

4 - Carga da tabela fato

5 - Criação de **views analíticas**

As views foram projetadas para simplificar consultas analíticas e facilitar o uso por dashboards e agentes de IA.

## 📊 Dashboard Analítico

Os dados são consumidos por um dashboard desenvolvido em **Power BI**, permitindo:

* análise de receita por categoria

* identificação de categorias mais vendidas

* análise temporal de vendas

* visão consolidada de métricas de negócio

📷 Exemplo do dashboard:
```
dashboard_performance_categ.png
dashboard_retencao_cliente.png
dashboard_visao_geral.png
```

## 🤖 Agente de IA para Consulta de Dados

Além do dashboard, foi desenvolvido um **agente conversacional** que permite consultar os dados utilizando linguagem natural.

O agente recebe perguntas via Telegram e executa consultas no banco automaticamente.
```
Fluxo do agente:

Usuário (Telegram)
      ↓
Automação (n8n)
      ↓
IA gera SQL
      ↓
Consulta no PostgreSQL
      ↓
IA interpreta o resultado
      ↓
Resposta enviada ao usuário
```

## 🎥 Demonstração

Uma demonstração do funcionamento do agente pode ser encontrada em:
```
docs/OlistChat.mp4
```

O vídeo mostra:

* perguntas feitas via Telegram

* geração automática de SQL

* consulta no banco

* resposta interpretada pela IA
