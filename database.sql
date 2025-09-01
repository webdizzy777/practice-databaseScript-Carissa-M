-- Create a complete SQL database creation script and test it.
-- The script should include:
-- ● Three tables that have at least one foreign relationship key.
-- ● CREATE TABLE, DROP TABLE, and INSERT statements.
-- ● Being wrapped in a transaction.

START TRANSACTION;

DROP TABLE IF EXISTS orders, items, customers;

CREATE  TABLE customers(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
firstName VARCHAR(45) NOT NULL,
lastName VARCHAR(45) NOT NULL,
email VARCHAR(50) NOT NULL
);

CREATE TABLE items(
itemId INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
itemName VARCHAR(45) NOT NULL,
price DECIMAL(7,2) NOT NULL
);

CREATE TABLE orders(
orderId INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL REFERENCES customers(id),
item_id INT NOT NULL REFERENCES items(itemId),
quantity INT NOT NULL 
);

INSERT INTO customers (firstName, lastName, email) VALUES
('Emma', 'Johnson', 'emma.johnson@gmail.com'),
('Liam', 'Carter', 'liam.carter@gmail.com'),
('Sophia', 'Martinez', 'sophia.martinez@gmail.com'),
('Noah', 'Williams', 'noah.williams@hotmail.com'),
('Olivia', 'Brown', 'olivia.brown@yahoo.com');

INSERT INTO items (itemName, price) VALUES
('Laptop', 999.99),
('Headphones', 149.50),
('Keyboard', 79.95),
('Monitor', 249.00),
('Mouse', 39.99);

INSERT INTO orders (customer_id, item_id, quantity) VALUES
(1, 2, 3),
(2, 4, 1),
(3, 1, 5),
(4, 3, 2),
(5, 5, 4),
(1, 1, 2),
(2, 2, 6),
(3, 5, 1),
(4, 4, 3),
(5, 3, 2);

COMMIT;