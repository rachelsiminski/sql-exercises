USE northwind;

-- 1. Add a new supplier. 
INSERT INTO suppliers (CompanyName, ContactName)
VALUES ("The Cabled Fable", "Rachel");
SELECT *
FROM suppliers;

-- 2. Add a new product provided by that supplier 
INSERT INTO products (ProductName, UnitPrice, SupplierID)
VALUES ('Book', 15, (SELECT SupplierID FROM suppliers WHERE CompanyName = 'The Cabled Fable'));
SELECT *
FROM products;

-- 3. List all products and their suppliers. 
SELECT products.*, suppliers.CompanyName
FROM products
INNER JOIN suppliers
    on products.SupplierID = suppliers.SupplierID;
    
-- 4. Raise the price of your new product by 15%. 
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'Book';

-- 5. List the products and prices of all products from that supplier. 
SELECT ProductName, UnitPrice
FROM products
WHERE SupplierID = (SELECT SupplierID FROM suppliers WHERE CompanyName = 'The Cabled Fable');

-- 6. Delete the new product. 
DELETE FROM products
WHERE ProductName = 'Book';

-- 7. Delete the new supplier. 
DELETE FROM suppliers
WHERE CompanyName = 'The Cabled Fable';

-- 8. List all products.  
SELECT *
FROM products;

-- 9. List all suppliers.
SELECT *
FROM suppliers;
--adding this comment so i can push