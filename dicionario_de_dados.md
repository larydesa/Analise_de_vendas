# 📚 Dicionário de Dados — Análise de Vendas

## 1. Sobre a documentação

Este documento apresenta as principais tabelas, colunas e relacionamentos utilizados no projeto de análise de vendas desenvolvido com a base de dados **AdventureWorksDW2019**, no SQL Server.

O objetivo é facilitar a compreensão dos dados utilizados nas consultas SQL, na organização das informações no Excel e na construção do dashboard no Power BI.

## 2. Tabela principal: FactInternetSales

**Descrição:** Armazena as informações das vendas realizadas pela internet, incluindo pedidos, produtos, quantidades e valores financeiros.

| Coluna | Tradução | Descrição |
|---|---|---|
| SalesOrderNumber | Número do pedido | Identifica o pedido de venda. |
| SalesOrderLineNumber | Número da linha do pedido | Identifica cada item dentro de um pedido. |
| OrderDateKey | Código da data do pedido | Identifica a data em que a venda foi realizada. |
| ProductKey | Código do produto | Identifica o produto vendido. |
| OrderQuantity | Quantidade pedida | Quantidade de unidades vendidas. |
| UnitPrice | Preço unitário | Valor de venda de cada unidade. |
| SalesAmount | Valor da venda | Valor total da linha de venda. |
| TotalProductCost | Custo total do produto | Custo associado aos produtos vendidos na linha. |

## 3. Tabela: DimProduct

**Descrição:** Armazena informações descritivas sobre os produtos comercializados.

| Coluna | Tradução | Descrição |
|---|---|---|
| ProductKey | Código do produto | Identificador único do produto. |
| EnglishProductName | Nome do produto | Nome do produto em inglês. |
| Color | Cor | Cor cadastrada para o produto. |
| ListPrice | Preço de tabela | Preço de tabela do produto. |

## 4. Tabela: DimDate

**Descrição:** Armazena informações relacionadas ao calendário, permitindo análises temporais das vendas.

| Coluna | Tradução | Descrição |
|---|---|---|
| DateKey | Código da data | Identificador da data no banco de dados. |
| FullDateAlternateKey | Data completa | Representa a data no formato de calendário. |
| CalendarYear | Ano calendário | Ano em que a data está localizada. |
| EnglishMonthName | Nome do mês | Nome do mês em inglês. |
| MonthNumberOfYear | Número do mês | Representa o mês em formato numérico. |

## 5. Relacionamentos entre as tabelas

O modelo utiliza a tabela `FactInternetSales` como tabela central, relacionada às dimensões de produtos e datas.

### Relacionamento 1 — Vendas e Produtos

- Tabela principal: `FactInternetSales`
- Coluna: `ProductKey`
- Tabela relacionada: `DimProduct`
- Coluna: `ProductKey`
- Cardinalidade: Muitos para Um (*:1).

Permite identificar quais produtos foram vendidos e analisar o faturamento e a quantidade vendida por produto.

### Relacionamento 2 — Vendas e Datas

- Tabela principal: `FactInternetSales`
- Coluna: `OrderDateKey`
- Tabela relacionada: `DimDate`
- Coluna: `DateKey`
- Cardinalidade: Muitos para Um (*:1).

Permite analisar o desempenho das vendas por ano, mês e período.

## 6. Indicadores utilizados na análise

| Indicador | Descrição |
|---|---|
| Faturamento Total | Soma dos valores das vendas. |
| Quantidade Vendida | Soma das unidades comercializadas. |
| Total de Pedidos | Quantidade distinta de pedidos realizados. |
| Média de Vendas | Valor médio das vendas. |
| Maior Venda | Maior valor encontrado em uma venda. |
| Menor Venda | Menor valor encontrado em uma venda. |

## 7. Estrutura do modelo de dados

O modelo segue uma estrutura semelhante ao modelo estrela (*Star Schema*), com uma tabela de fatos central e tabelas dimensionais relacionadas.

**Representação simplificada:**

```text
             DimProduct
                  |
                  | ProductKey
                  |
                  *
           FactInternetSales
                  *
                  |
                  | OrderDateKey
                  |
               DimDate
```

## 8. Considerações finais

A utilização do dicionário de dados permite compreender melhor a estrutura das informações, identificar os campos necessários para as consultas e facilitar a interpretação dos resultados apresentados no dashboard.

A documentação também contribui para a organização, manutenção e entendimento do projeto de análise de vendas.
