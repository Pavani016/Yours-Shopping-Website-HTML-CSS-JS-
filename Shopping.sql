-- Yours Shopping Website - Database Project by Pavani
-- Created in Oracle SQL Plus

CREATE TABLE Customers (
  customer_id NUMBER PRIMARY KEY,
  name VARCHAR2(50),
  city VARCHAR2(30),
  phone VARCHAR2(15)
);

CREATE TABLE Products (
  product_id NUMBER PRIMARY KEY,
  product_name VARCHAR2(100),
  category VARCHAR2(30),
  price NUMBER,
  stock NUMBER
);

CREATE TABLE Orders (
  order_id NUMBER PRIMARY KEY,
  customer_id NUMBER,
  order_date DATE,
  total_amount NUMBER
);

INSERT INTO Customers VALUES (1, 'Pavani', 'Hyderabad', '9876543210');
INSERT INTO Customers VALUES (2, 'Sravani', 'Warangal', '9123456789');
INSERT INTO Customers VALUES (3, 'Anitha', 'Karimnagar', '9988776655');
INSERT INTO Customers VALUES (4, 'Divya', 'Hyderabad', '9000123456');
INSERT INTO Customers VALUES (5, 'Lakshmi', 'Nizamabad', '9555666777');

INSERT INTO Products VALUES (101, 'Kanchi Pattu Saree', 'Sarees', 4999, 10);
INSERT INTO Products VALUES (102, 'Georgette Saree', 'Sarees', 1299, 20);
INSERT INTO Products VALUES (103, 'Cotton Kurti', 'Dresses', 899, 25);
INSERT INTO Products VALUES (104, 'Anarkali Dress', 'Dresses', 1999, 15);
INSERT INTO Products VALUES (105, 'Gold Jhumkas', 'Jewellery', 799, 30);
INSERT INTO Products VALUES (106, 'Diamond Necklace', 'Jewellery', 2999, 8);
INSERT INTO Products VALUES (107, 'Lipstick Combo', 'Makeup', 499, 50);
INSERT INTO Products VALUES (108, 'Foundation', 'Makeup', 999, 40);
INSERT INTO Products VALUES (109, 'Mixer Grinder', 'Appliances', 2499, 12);
INSERT INTO Products VALUES (110, 'Air Fryer', 'Appliances', 3999, 7);

INSERT INTO Orders VALUES (1001, 1, '01-DEC-26', 4999);
INSERT INTO Orders VALUES (1002, 2, '01-DEC-26', 2198);
INSERT INTO Orders VALUES (1003, 1, '02-DEC-26', 799);
INSERT INTO Orders VALUES (1004, 3, '02-DEC-26', 3999);
INSERT INTO Orders VALUES (1005, 4, '03-DEC-26', 1299);

COMMIT;

-- Important Queries
SELECT * FROM Products WHERE category = 'Sarees';
SELECT product_name, price FROM Products ORDER BY price ASC;
SELECT product_name, price FROM Products WHERE price < 1000;
SELECT Customers.name, Orders.order_id, Orders.total_amount FROM Customers JOIN Orders ON Customers.customer_id = Orders.customer_id;
SELECT category, COUNT(*) AS total FROM Products GROUP BY category;
SELECT SUM(total_amount) AS total_sales FROM Orders;