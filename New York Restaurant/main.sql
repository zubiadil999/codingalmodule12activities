CREATE TABLE Menu (
    item_id INTEGER PRIMARY KEY,
    item_name TEXT,
    category TEXT,
    price REAL
);

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT
);

CREATE TABLE Staff (
    staff_id INTEGER PRIMARY KEY,
    staff_name TEXT,
    role TEXT,
    salary REAL
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    item_id INTEGER,
    quantity INTEGER,
    order_date TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (item_id) REFERENCES Menu(item_id)
);

SELECT Customers.customer_name, Menu.item_name, Orders.quantity
FROM Orders
JOIN Customers ON Orders.customer_id = Customers.customer_id
JOIN Menu ON Orders.item_id = Menu.item_id;

SELECT Menu.item_name, SUM(Orders.quantity) AS total_sold
FROM Orders
JOIN Menu ON Orders.item_id = Menu.item_id
GROUP BY Menu.item_name;

SELECT Menu.item_name, SUM(Orders.quantity) AS total_sold
FROM Orders
JOIN Menu ON Orders.item_id = Menu.item_id
GROUP BY Menu.item_name
ORDER BY total_sold DESC
LIMIT 1;

SELECT SUM(Menu.price * Orders.quantity) AS total_revenue
FROM Orders
JOIN Menu ON Orders.item_id = Menu.item_id;