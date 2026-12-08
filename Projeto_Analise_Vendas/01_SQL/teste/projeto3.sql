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