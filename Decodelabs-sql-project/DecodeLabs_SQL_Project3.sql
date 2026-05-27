USE decodelabs_sql_project;

SELECT * FROM orders;

SELECT OrderID, CustomerID, Product, Quantity, TotalPrice, OrderStatus FROM orders;

SELECT OrderID, CustomerID, Product, TotalPrice, OrderStatus FROM orders WHERE OrderStatus = 'Delivered';

SELECT OrderID, CustomerID, Product, TotalPrice, OrderStatus FROM orders WHERE OrderStatus = 'Delivered' AND TotalPrice > 1000;

SELECT OrderID, Product, OrderStatus, TotalPrice FROM orders WHERE OrderStatus = 'Cancelled' OR OrderStatus = 'Returned';

SELECT OrderID, CustomerID, PaymentMethod, TotalPrice FROM orders WHERE PaymentMethod LIKE 'Credit%';

SELECT OrderID, CustomerID, Product, TotalPrice FROM orders ORDER BY TotalPrice DESC LIMIT 10;

SELECT OrderID, Product, Quantity, TotalPrice FROM orders ORDER BY TotalPrice ASC LIMIT 10;

SELECT COUNT(*) AS TotalOrders FROM orders;

SELECT SUM(TotalPrice) AS TotalRevenue FROM orders;

SELECT ROUND(AVG(TotalPrice), 2) AS AvgOrderValue FROM orders;

SELECT MIN(TotalPrice) AS CheapestOrder, MAX(TotalPrice) AS MostExpensiveOrder FROM orders;

SELECT Product, COUNT(*) AS TotalOrders, SUM(TotalPrice) AS TotalRevenue, ROUND(AVG(TotalPrice), 2) AS AvgOrderValue FROM orders GROUP BY Product ORDER BY TotalRevenue DESC;

SELECT OrderStatus, COUNT(*) AS OrderCount FROM orders GROUP BY OrderStatus ORDER BY OrderCount DESC;

SELECT PaymentMethod, COUNT(*) AS TotalOrders, SUM(TotalPrice) AS TotalRevenue FROM orders GROUP BY PaymentMethod ORDER BY TotalRevenue DESC;

SELECT ReferralSource, COUNT(*) AS TotalOrders FROM orders GROUP BY ReferralSource ORDER BY TotalOrders DESC;

SELECT Product, SUM(TotalPrice) AS TotalRevenue FROM orders GROUP BY Product HAVING TotalRevenue > 50000 ORDER BY TotalRevenue DESC;

SELECT PaymentMethod, COUNT(*) AS UsageCount FROM orders GROUP BY PaymentMethod HAVING UsageCount > 200;

SELECT Product, COUNT(*) AS DeliveredOrders, SUM(TotalPrice) AS Revenue FROM orders WHERE OrderStatus = 'Delivered' GROUP BY Product ORDER BY Revenue DESC;

SELECT CouponCode, COUNT(*) AS TimesUsed, ROUND(SUM(TotalPrice), 2) AS TotalRevenue FROM orders WHERE CouponCode IS NOT NULL GROUP BY CouponCode ORDER BY TimesUsed DESC;

SELECT Product, SUM(TotalPrice) AS ProductRevenue, ROUND(SUM(TotalPrice) * 100.0 / (SELECT SUM(TotalPrice) FROM orders), 2) AS RevenuePercentage FROM orders GROUP BY Product ORDER BY RevenuePercentage DESC;

SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, COUNT(*) AS TotalOrders, ROUND(SUM(TotalPrice), 2) AS MonthlyRevenue FROM orders GROUP BY Month ORDER BY Month ASC;