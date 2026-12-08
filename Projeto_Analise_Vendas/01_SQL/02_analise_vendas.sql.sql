-- Atividade 08
select
sum (SalesAmount) AS 'Valor da venda'
from FactInternetSales


-- Atividade 09
select
count(DISTINCT SalesOrderNumber) AS 'Número do pedido'
from FactInternetSales


-- Atividade 10
select
min(SalesAmount) AS 'Menor venda',
max(SalesAmount) AS 'Maior venda',
avg(SalesAmount) AS 'Média de vendas'
from FactInternetSales

-- -- Atividade 11
select
ProductKey as 'Chave do Produto',
sum(SalesAmount) AS 'Valor da venda'
from FactInternetSales
group by ProductKey
order by 2 desc 


-- Atividade 12
select
ProductKey as 'Chave do Produto',
sum(SalesAmount) AS 'Valor da venda'
from FactInternetSales
group by ProductKey
having  sum(SalesAmount) > 10000
order by 2 desc


-- -- Atividade 13
select
SalesOrderNumber 'Número do pedido',
sum(SalesAmount) AS 'Valor da venda',
case 
when sum(SalesAmount) < 500                    then 'Venda pequena'
when sum(SalesAmount) between 500 and 2000     then 'Venda média'
else 'Venda grande'

end ClassificacaoDaVenda

from FactInternetSales
group by SalesOrderNumber


