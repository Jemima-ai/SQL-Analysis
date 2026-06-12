SELECT * FROM [Dataset for Data Analytics]

"Total Revenue"
select sum("TotalPrice") AS "Total Revenue" 
from "Dataset for Data Analytics"

--Order by Status
Select "OrderStatus", count(*) AS "order count"
from [Dataset for Data Analytics]
group by OrderStatus
order by [order count] desc

--AVG Order Value By Product
select PRODUCT,
AVG("Totalprice") AS "Avg Order Value"
from "Dataset for Data Analytics"
group by product
order by "AVG Order Value"

-- Top 5 Products By Revenue
SELECT TOP 5
    PRODUCT,
    SUM(TotalPrice) AS [Total Revenue]
FROM [Dataset for Data Analytics]
GROUP BY PRODUCT
ORDER BY [Total Revenue] DESC;

--Order by Payment Method
SELECT
    [PaymentMethod],
    COUNT(*) AS Orders
FROM [Dataset for Data Analytics]
GROUP BY [PaymentMethod]
ORDER BY [Orders] DESC

--Referral Source by Revenue
SELECT
    [ReferralSource],
    SUM(TotalPrice) AS Revenue
FROM [Dataset for Data Analytics]
GROUP BY [ReferralSource]
Order by ("Revenue") DESC

--Average product Quantity
SELECT
    Product,
    AVG(Quantity) AS Avg_Qty
FROM [Dataset for Data Analytics]
GROUP BY Product
ORDER BY Avg_Qty DESC;