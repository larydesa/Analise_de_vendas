select 
t1.SalesOrderNumber as Pedido,
t1.OrderQuantity as Quantidade,
t1.SalesAmount as Valor,
t2.ProductKey as Chave,
t2.EnglishProductName as Produto,
t2.Color as Cor

from FactInternetSales as T1
	inner join DimProduct  T2 ON t1.ProductKey = t2.ProductKey




