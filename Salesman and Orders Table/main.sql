CREATE TABLE Salesman (
    salesman_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT,
    commission REAL
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    order_amount REAL,
    salesman_id INTEGER,
    FOREIGN KEY (salesman_id) REFERENCES Salesman(salesman_id)
);

INSERT INTO Salesman (name, city, commission)
VALUES 
('Amit', 'Delhi', 0.15),
('Neha', 'Mumbai', 0.12);

INSERT INTO Orders (customer_name, order_amount, salesman_id)
VALUES 
('Rohan', 5000, 1),
('Priya', 7000, 2);