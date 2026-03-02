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
('Mobile', 'Electronics', 30000, 25),
('Shoes', 'Fashion', 2500, 50),
('T-Shirt', 'Fashion', 800, 100),
('Headphones', 'Electronics', 2000, 40);

SELECT COUNT(*) AS Total_Products FROM Products;

SELECT SUM(stock) AS Total_Stock FROM Products;

SELECT AVG(price) AS Average_Price FROM Products;

SELECT MIN(price) AS Lowest_Price FROM Products;

SELECT category, AVG(price) AS Avg_Price
FROM Products
GROUP BY category;