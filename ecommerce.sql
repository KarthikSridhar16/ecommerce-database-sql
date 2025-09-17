CREATE DATABASE ecommerce;

USE ecommerce;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    address TEXT NOT NULL
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john.doe@example.com', '123 Main St'),
('Jane Smith', 'jane.smith@example.com', '456 Oak Rd'),
('Sam Brown', 'sam.brown@example.com', '789 Pine Ave');

INSERT INTO products (name, price, description) VALUES
('Product A', 30.00, 'Description of Product A'),
('Product B', 20.00, 'Description of Product B'),
('Product C', 50.00, 'Description of Product C');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-08-01', 100.00),
(2, '2025-08-05', 150.00),
(3, '2025-08-10', 200.00);


SELECT DISTINCT c.name, c.email
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date > CURDATE() - INTERVAL 30 DAY;

SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

UPDATE products
SET price = 45.00
WHERE name = 'Product C';

ALTER TABLE products
ADD COLUMN discount DECIMAL(5, 2) DEFAULT 0.00;

SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

SELECT * FROM orders
WHERE total_amount > 150.00;

SELECT AVG(total_amount) AS average_order_total
FROM orders;

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),  
(3, 3, 3);

