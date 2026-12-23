USE northwind;

-- 1. How many suppliers are there?  Use a query! 
SELECT COUNT(*) as number_of_suppliers
FROM suppliers; 

-- 2. What is the sum of all the employee's salaries? 
SELECT SUM(Salary) as sum_of_salaries
FROM employees;

-- 3. What is the price of the cheapest item that Northwind sells?   
SELECT MIN(UnitPrice) as minimum_price
FROM products;

-- 4. What is the average price of items that Northwind sells?   
SELECT AVG(UnitPrice) as average_price
FROM products;

-- 5. What is the price of the most expensive item that Northwind sells?   
SELECT MAX(UnitPrice) as highest_price
FROM products;

-- 6. What is the supplier ID of each supplier and the number of items they supply?  
-- You can answer this query by only looking at the Products table. 
SELECT SupplierID, COUNT(*)
FROM products
GROUP BY SupplierID; 

-- 7. What is the category ID of each category and the average price of each item in the 
-- category?  You can answer this query by only looking at the Products table. 
SELECT CategoryID, AVG(UnitPrice)
FROM products
GROUP BY CategoryID;

-- 8. For suppliers that provide at least 5 items to Northwind, what is the supplier ID of 
-- each supplier and the number of items they supply?  You can answer this query 
-- by only looking at the Products table. 
SELECT SupplierID, COUNT(*)
FROM products
GROUP BY SupplierID
HAVING COUNT(*) >= 5; 

-- 9. List the product id, product name, and inventory value (unit price * units on 
-- hand).  Sort the results in descending order by value.  If two or more have the 
-- same value, order by product name. 
SELECT ProductID, ProductName, (UnitPrice * UnitsInStock) AS InventoryValue
FROM products
ORDER BY InventoryValue DESC, ProductName;
