-- Mini Sales Database
-- A simple SQL project for learning relational databases
-- Database: SQLite

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Sample customers
INSERT INTO customers VALUES (1, 'Ana', 'Recife');
INSERT INTO customers VALUES (2, 'Bruno', 'Olinda');
INSERT INTO customers VALUES (3, 'Carla', 'Jaboatao');

-- Sample products
INSERT INTO products VALUES (1, 'Notebook', 2500.00);
INSERT INTO products VALUES (2, 'Mouse', 80.00);
INSERT INTO products VALUES (3, 'Keyboard', 150.00);

-- Sample sales
INSERT INTO sales VALUES (1, 1, 2, 2);
INSERT INTO sales VALUES (2, 2, 1, 1);
INSERT INTO sales VALUES (3, 3, 3, 1);
INSERT INTO sales VALUES (4, 1, 3, 2);

-- View all customers
SELECT * FROM customers;

-- View products ordered by price
SELECT * FROM products
ORDER BY price DESC;

-- View sales with customer and product names
SELECT
    customers.name AS customer,
    products.name AS product,
    sales.quantity,
    products.price,
    sales.quantity * products.price AS total
FROM sales
JOIN customers ON sales.customer_id = customers.customer_id
JOIN products ON sales.product_id = products.product_id;

-- Total sales amount
SELECT SUM(sales.quantity * products.price) AS total_revenue
FROM sales
JOIN products ON sales.product_id = products.product_id;
