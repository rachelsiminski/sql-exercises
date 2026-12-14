USE northwind;

-- 1. Add a new supplier. 
INSERT INTO suppliers (CompanyName, ContactName)
VALUES ("The Cabled Fable", "Rachel");
SELECT *
FROM suppliers;

-- 2. Add a new product provided by that supplier 
INSERT INTO products (ProductName, SupplierID)
VALUES ("Book", 31);
SELECT *
FROM products;

-- 3. List all products and their suppliers. 
SELECT products.*, suppliers.CompanyName
FROM products
INNER JOIN suppliers
    on products.SupplierID = suppliers.SupplierID;
    
-- 4. Raise the price of your new product by 15%. 
-- 5. List the products and prices of all products from that supplier. 
-- 6. Delete the new product. 
-- 7. Delete the new supplier. 
-- 8. List all products.  
-- 9. List all suppliers.