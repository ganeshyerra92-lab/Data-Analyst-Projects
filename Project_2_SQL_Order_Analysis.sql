USE Day4_Practice;
SELECT SUM(Amount) AS Total_Revenue FROM Orders;

USE Day4_Practice;
SELECT City, SUM(Amount) AS Revenue, COUNT(*) AS Total
FROM Orders
GROUP BY City
ORDER BY Revenue DESC;

USE Day4_Practice;
SELECT Customer, SUM(Amount) AS Total_Spent
FROM Orders
GROUP BY customer
ORDER BY Total_Spent DESC
LIMIT 1;

USE Day4_Practice;
SELECT AVG(Amount) AS Avg_Order_Value FROM Orders;

USE Day4_Practice;
SELECT COUNT(*) AS Big_Orders FROM Orders WHERE Amount>5;

USE Day4_Practice;
SELECT c.CustomerName, c.City, o.Amount
FROM Customers c
JOIN Orders o ON c.CustomerName = o.Customer;

USE Day4_Practice; 
SELECT
CASE WHEN Amount > 5000 THEN 'Big'
WHEN Amount > 3000 THEN 'Medium'
ELSE 'Small' END AS Order_Type,
COUNT(*) AS Total
FROM Orders
GROUP BY Order_Type;

USE Day4_Practice;
WITH CityTotal AS (
 SELECT City, SUM(Amount) AS total_amt
 FROM Orders GROUP BY City
)
SELECT*FROM CityTotal ORDER BY total_amt DESC; 

USE Day4_Practice;
SELECT Customer, Amount,
RANK() OVER (ORDER BY Amount DESC) AS mk
FROM Orders;

USE Day4_Practice;
SELECT Customer, COUNT(*) AS Orders_Count, SUM(Amount) AS Total_Spent
FROM Orders
GROUP BY customer
ORDER BY Total_Spent DESC;
 