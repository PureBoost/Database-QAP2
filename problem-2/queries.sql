--Tables and Data
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(50),
    price INT,
    stock_quantity INT
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date DATE
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT
);

--Insert

INSERT INTO products (product_name, price, stock_quantity) VALUES
('Gpu', 800, 10),
('Cpu', 400, 15),
('Case', 105, 20),
('Monitor', 300, 8),
('Ram', 2000, 2);

INSERT INTO customers (first_name, last_name, email) VALUES
('Jim', 'Pickens', 'JPickens@store.com'),
('Donald', 'Hynes', 'DHynes@store.com'),
('Santa', 'Claus', 'SClaus@store.com'),
('Kevin', 'CallMe', 'KCallMe@store.com');

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2020-09-01'),
(2, '2020-09-06'),
(3, '2019-12-13'),
(4, '2021-08-20');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 5, 2), (1, 2, 1),
(2, 3, 1), (2, 2, 2),
(3, 4, 2), (3, 3, 2),
(4, 2, 1), (4, 4, 1);

--Queries
SELECT product_name, stock_quantity FROM products

SELECT product_name, quantity FROM order_items JOIN products ON order_items.product_id = products.id WHERE order_id = 1;

SELECT orders.id AS order_id, orders.order_date, products.product_name, order_items.quantity FROM orders JOIN order_items ON orders.id = order_items.order_id JOIN products ON order_items.product_id = products.id WHERE orders.customer_id = 2;

--Updates (Order 1: Jim Pickens)
UPDATE products SET stock_quantity = stock_quantity - 2 WHERE id = 5; 
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 2;

--Removes
DELETE FROM order_items WHERE order_id = 2;
DELETE FROM orders WHERE id = 2;
