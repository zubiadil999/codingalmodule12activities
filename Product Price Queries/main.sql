CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price REAL,
    stock INTEGER
);

INSERT INTO Products (product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Shoes', 'Fashion', 2500, 50),
('Mobile', 'Electronics', 30000, 25),
('T-Shirt', 'Fashion', 800, 100);

SELECT * FROM Products
WHERE price < 3000;

SELECT * FROM Products
WHERE category = 'Electronics' AND price > 40000;

SELECT * FROM Products
WHERE price IN (800, 2500);

SELECT * FROM Products
WHERE NOT stock < 20;