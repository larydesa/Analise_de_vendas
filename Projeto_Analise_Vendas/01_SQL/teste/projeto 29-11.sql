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