# 🤖 Agente de IA para Consulta de Dados
## 🎯 Objetivo

Permitir que usuários consultem dados de vendas utilizando **linguagem natural** através do *Telegram*.

O agente interpreta a pergunta, gera automaticamente uma consulta SQL e retorna a resposta em linguagem natural.

## 🧩 Arquitetura do Agente
O agente é orquestrado utilizando o n8n e se conecta ao banco PostgreSQL.

**Fluxo simplificado:**
```
Usuário (Telegram)
      ↓
Telegram Trigger
      ↓
GPT (interpretação da pergunta + geração de SQL)
      ↓
Execução da consulta no PostgreSQL
      ↓
GPT (interpretação do resultado)
      ↓
Resposta enviada ao usuário no Telegram
```
### 🔄 Fluxo detalhado do workflow

**1- Recebimento da pergunta**

 O Usuário envia uma pergunta no Telegram, por exemplo:
 ```
 Quais são as 3 categorias com maior receita?
 ```
 O evento é capturado pelo **Telegram Trigger** no n8n.

 **2- Interpretação da pergunta**

 Um modelo de IA recebe a pergunta do usuário e gera uma consulta SQL baseada nas views analíticas disponíveis.

Exemplo de SQL gerado:
```
SELECT product_category_name,
       receita_total
FROM vw_receita_categoria
ORDER BY receita_total DESC
LIMIT 3;
```
**3- Interpretação da pergunta**

A consulta é executada no banco PostgreSQL utilizando um node de query no n8n.

O resultado retorna em formato JSON.

Exemplo:
```
[
  {
    "product_category_name": "cama_mesa_banho",
    "receita_total": 1748451.57
  },
  {
    "product_category_name": "beleza_saude",
    "receita_total": 1692334.17
  }
]
```

**4- Interpretação do resultado**

Outro modelo de IA transforma o resultado da consulta em uma resposta amigável para o usuário.

Exemplo de resposta:
```
As três categorias com maior receita são:

1. Cama, mesa e banho – R$ 1.748.451,57
2. Beleza e saúde – R$ 1.692.334,17
3. ...
```

**5-Envio da resposta**

O n8n envia a resposta final de volta ao usuário no Telegram.

## 💬 Exemplos de perguntas suportadas

* Qual categoria gera mais receita?

* Quais são as 3 categorias com maior receita?

* Qual a receita da categoria cama_mesa_banho?

* Qual a diferença de receita entre as duas categorias que mais vendem?

## 📹 Demonstração

A demonstração do agente pode ser encontrada na pasta:

```
docs/OlistChat.mp4
```