-- atividade 1 
select top (20) *
from FactInternetSales

-- atividade 2
select
	SalesOrderNumber,
	OrderQuantity,
	SalesAmount
from FactInternetSales

-- Atividade 03
select
	SalesOrderNumber AS 'Número do pedido',
	OrderQuantity AS 'Quantidade vendida',
	UnitPrice AS 'Preço unitário',
	SalesAmount AS 'Valor da venda'
from FactInternetSales

-- Atividade 04
select 
SalesOrderNumber AS 'Número do pedido',
SalesAmount AS 'Valor da venda'
from FactInternetSales
where SalesAmount > 1000

-- Atividade 05
select
SalesOrderNumber AS 'Número do pedido',
SalesAmount AS 'Valor da venda'
from FactInternetSales
where SalesAmount between 500 and 2000
order by SalesAmount 



-- Atividade 06
select
EnglishProductName AS 'Nome do Produto',
Color AS Cor,
ListPrice AS 'Preço de Tabela'
from DimProduct
where Color in ('Black', 'Red', 'Silver')


-- Atividade 07
select
EnglishProductName AS 'Nome do Produto',
Color AS Cor,
ListPrice AS 'Preço de Tabela'
from DimProduct
where EnglishProductName like '%Bike%'