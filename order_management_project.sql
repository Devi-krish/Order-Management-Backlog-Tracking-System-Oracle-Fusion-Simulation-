CREATE DATABASE order_management;
USE order_management;
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    created_date DATE
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE backlog (
    backlog_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    reason VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
CREATE TABLE rma (
    rma_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    return_reason VARCHAR(100),
    return_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers (customer_name, email, phone, created_date)
VALUES
('Ravi Kumar', 'ravi@gmail.com', '9876543210', CURDATE()),
('Anita Sharma', 'anita@gmail.com', '9123456780', CURDATE());

INSERT INTO orders (customer_id, order_date, order_status, amount)
VALUES
(1, CURDATE(), 'SHIPPED', 15000),
(2, CURDATE(), 'PENDING', 22000),
(1, CURDATE(), 'PENDING', 18000);
INSERT INTO backlog (order_id, reason)
SELECT order_id, 'Pending Order'
FROM orders
WHERE order_status = 'PENDING';
INSERT INTO rma (order_id, return_reason, return_date)
VALUES (1, 'Damaged product', CURDATE());


SELECT * FROM backlog;

SELECT c.customer_name, o.order_status, o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;


