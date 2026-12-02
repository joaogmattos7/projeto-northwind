# Northwind SQL Analytics

Análises de negócio em SQL sobre o banco **Northwind**, rodando em PostgreSQL com Docker. O projeto responde perguntas de receita, segmentação de clientes e desempenho de produtos usando CTEs, funções de janela (`LAG`, `NTILE`, `SUM() OVER`) e views.

## Perguntas que o projeto responde

| # | Pergunta de negócio | Query |
|---|---------------------|-------|
| 01 | Qual foi a receita total em 1997? | [`01_receita_total_97.sql`](queries/01_receita_total_97.sql) |
| 02 | Como a receita cresce mês a mês e qual o acumulado do ano (YTD)? | [`02_receita_acumulada_ytd.sql`](queries/02_receita_acumulada_ytd.sql) |
| 03 | Quanto cada cliente já pagou no total? | [`03_receita_total_cliente.sql`](queries/03_receita_total_cliente.sql) |
| 04 | Como dividir os clientes em 5 grupos por valor pago? | [`04_receita_total_grupo.sql`](queries/04_receita_total_grupo.sql) |
| 05 | Quais clientes dos grupos 3, 4 e 5 podem entrar numa ação de marketing? | [`05_receita_total_grupo_low.sql`](queries/05_receita_total_grupo_low.sql) |
| 06 | Quais são os 10 produtos que mais vendem? | [`06_top_10_produtos.sql`](queries/06_top_10_produtos.sql) |
| 07 | Quais clientes do Reino Unido pagaram mais de US$ 1.000? | [`07_uk_clientes_acima_1000.sql`](queries/07_uk_clientes_acima_1000.sql) |
| 08 | Quanto tempo cada cliente leva, em média, para fazer um novo pedido? | [`08_recompra_clientes.sql`](queries/08_recompra_clientes.sql) |
| 09 | Qual transportadora mais atrasa entregas, e quanto atrasa em média? | [`09_pedidos_atrasados.sql`](queries/09_pedidos_atrasados.sql) |
| 10 | Qual o ticket médio (receita por pedido) de cada país? | [`10_ticket_medio_pais.sql`](queries/10_ticket_medio_pais.sql) |

A receita de cada item é calculada como `unit_price * quantity * (1 - discount)`.

## Alguns resultados

Receita de 1997 mês a mês (barras) e acumulada no ano (linha), da query 02. O ano fechou em US$ 617 mil, com dezembro como melhor mês (71 mil) e junho como pior (36 mil).

![Receita de 1997 mês a mês e acumulada](pics/receita_1997.png)

Tempo médio entre pedidos por cliente, da query 08, considerando todos os anos e apenas clientes com 5 ou mais pedidos. O cliente que mais rápido volta a comprar leva em média 19 dias, e os mais lentos chegam a 151. A mediana é de 63 dias.

![Dias entre pedidos por cliente](pics/recompra_clientes.png)

## Como rodar

**Pré-requisito:** [Docker Desktop](https://www.docker.com/get-started) aberto e em execução.

```bash
git clone https://github.com/joaogmattos7/projeto-northwind.git
cd projeto-northwind
cp .env.example .env   # no Windows (PowerShell): copy .env.example .env
docker compose up -d
```

O `.env` guarda usuário e senha do banco e do pgAdmin. Edite os valores se quiser, antes da primeira subida.

Na primeira subida, o Postgres carrega o `northwind.sql` automaticamente. Para acompanhar:

```bash
docker compose logs -f db
```

O banco está pronto quando aparecer `database system is ready to accept connections`.

### Acessar o banco

**Pelo navegador (pgAdmin):**

1. Abra http://localhost:5050 e entre com o e-mail e a senha definidos no seu `.env` (`PGADMIN_EMAIL` e `PGADMIN_PASSWORD`).
2. Em *Add New Server*, aba *Connection*: host `db`, porta `5432`, e o banco, usuário e senha definidos no seu `.env` (`POSTGRES_DB`, `POSTGRES_USER` e `POSTGRES_PASSWORD`).
3. Clique com o botão direito em `northwind`, abra o *Query Tool* e rode as queries da pasta `queries/`.

**Por um cliente instalado na sua máquina (DBeaver, psql, etc.):** host `localhost`, porta `55432`, com os mesmos banco, usuário e senha do `.env`.

### Comandos úteis

| Comando | O que faz |
|---------|-----------|
| `docker compose down` | Para os serviços e mantém os dados |
| `docker compose down -v` | Para os serviços e apaga os dados; o `northwind.sql` é recarregado na próxima subida |

## Estrutura do repositório

```
.
├── docker-compose.yml   # PostgreSQL 16 + pgAdmin
├── .env.example         # modelo das variáveis de ambiente
├── northwind.sql        # criação e carga das tabelas
├── queries/             # queries de análise, uma por arquivo
└── pics/                # diagrama entidade-relacionamento
```

## Sobre o banco

O Northwind é um banco de exemplo de uma empresa fictícia, a *Northwind Traders*, que importa e exporta alimentos de vários países. Ele funciona como um mini ERP e tem 14 tabelas. O diagrama abaixo mostra como elas se relacionam.

![Diagrama ER do Northwind](pics/northwind-er-diagram.png)

| Área | Tabelas | O que guardam |
|------|---------|---------------|
| Vendas | `orders`, `order_details` | Cada pedido e os itens dele (produto, preço, quantidade e desconto) |
| Clientes | `customers`, `customer_demographics`, `customer_customer_demo` | Empresas compradoras, país e segmentação demográfica |
| Produtos | `products`, `categories`, `suppliers` | Catálogo, categorias e fornecedores |
| Logística | `shippers` | Transportadoras que entregam os pedidos |
| Equipe | `employees`, `employee_territories`, `territories`, `region` | Funcionários e as regiões e territórios que atendem |
| Apoio | `us_states` | Lista de estados dos EUA |

Neste projeto, as análises usam principalmente `orders`, `order_details`, `customers` e `products`. O caminho mais comum é `customers → orders → order_details → products`.

## Próximos passos

- Criar uma view base de receita por item, para não repetir o cálculo em cada query.
- Padronizar o arredondamento em duas casas decimais nos resultados finais.
- Adicionar novas análises: curva ABC de produtos, receita por categoria, desempenho de funcionários e cohort mensal.

## Créditos

O banco Northwind é um conjunto de dados de exemplo originalmente distribuído pela Microsoft. O projeto foi inspirado em um curso de SQL analítico da Jornada de dados; as queries e a documentação aqui foram revisadas e ampliadas por mim.
