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