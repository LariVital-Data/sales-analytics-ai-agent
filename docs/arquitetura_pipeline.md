# 🏗️ Arquitetura do Pipeline de Dados

---

## 🎯 Objetivo

Construir um pipeline de dados que consolide informações de vendas,
gere indicadores estratégicos e permita análises via BI e IA.

---

## 🔄 Fluxo do Pipeline

```text
Fonte de dados - CSV (Kaggle)
   ↓
Camada Stage - (PostgreSQL)
   ↓
Processamento ETL (Pentaho PDI)
   ↓
Data Mart Analítico (Star Schema - dm)
   ↓
Views Analíticas
   ↓
Consumo
   |- Power BI 
   |- Agente de IA (N8N + GPT + Telegram)
```

## 🛠️ Tecnologias Utilizadas
| Camada | Tecnologia | 
|--------|-------------|
| Fonte de Dados| Kaggle(CSV)
| Banco de Dados | PostgreSQL |
| ETL | Pentaho Data Integration (PDI)
| Modelagem | Star Schema |
| Consumo | Power BI |
| Interface Conversacional | N8N + GPT + Telegram |

## 🛠️ 📐 Modelagem

 - Modelo dimensional (estrela)

- 1 fato central: fato_vendas

- Dimensões:

    - Cliente

    - Produto

    - Tempo

    - Pagamento

## ⚙️ Processos ETL
1. Carga dos dados brutos (stage)

2. Carga das dimensões

3. Carga da tabela fato

4. Criação das views analíticas

## 🧠 Pronto para IA

O Data Mart foi estruturado para facilitar consultas por agentes de IA, oferecendo:

- Métricas pré-calculadas

- Semântica clara

- Baixa complexidade de joins
- Estrutura otimizada para geração automática de SQL.

Isso permite que um agente de IA interprete perguntas em linguagem natural e gere consultas SQL diretamente sobre views analíticas.