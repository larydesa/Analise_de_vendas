-- Atividade 14

select 
t1.SalesOrderNumber as Pedido,
t1.OrderQuantity as Quantidade,
t1.SalesAmount as Valor,
t2.ProductKey as Chave,
t2.EnglishProductName as Produto,
t2.Color as Cor

from FactInternetSales as T1
	inner join DimProduct  T2 ON t1.ProductKey = t2.ProductKey



-- Atividade 15

select 
t1.SalesOrderNumber as Pedido,
t1.OrderDateKey as Quantidade,
t1.SalesAmount as Valor,
t2.DateKey,
t2.FullDateAlternateKey,
t2.CalendarYear,
t2.EnglishMonthName

from FactInternetSales as T1
	inner join DimDate  T2 ON t1.OrderDateKey = t2.DateKey




-- Atividade 16

select 
t1.SalesOrderNumber,
t1.OrderQuantity,
t1.SalesAmount,
t2.ProductKey,
t2.EnglishProductName,
t2.Color,
t3.FullDateAlternateKey,
t3.CalendarYear,
t3.EnglishMonthName

from FactInternetSales as T1
	inner join DimProduct  T2 ON t1.ProductKey = t2.ProductKey
	inner join DimDate T3     ON t1.OrderDateKey = t3.DateKey