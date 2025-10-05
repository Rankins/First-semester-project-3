-- Creating table customers.
CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	customer_name VARCHAR(255),
	email VARCHAR(255),
	join_date DATE
);

--Creating table products.
CREATE TABLE products (
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(255),
	category VARCHAR(255),
	price DECIMAL
);	

--Creating table orders.
CREATE TABLE orders (
	order_id SERIAL PRIMARY KEY,
	customer_id INT, 
	product_id INT, 
	quantity INT,
	order_date DATE,

	FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
	FOREIGN KEY (product_id) REFERENCES products(product_id)
);

--Inserting values into customers table.
INSERT INTO customers(customer_id, customer_name, email , join_date)
VALUES('1',	'John Doe',	'johndoe@gmail.com',	'15/01/2024'),
('2',	'Jane Doe',	'janedoe@gmail.com',	'16/02/2024'),
('3',	'Sarah Johnson', 'sarahjohnson@gmail.com',	'17/03/2024'),
('4',	'Michael Chen',	'michaelchen@gmail.com',	'18/04/2024'),
('5',	'Jonathan Harris',	'jonathanharris@gmail.com',	'19/05/2024'),
('6',	'Matthew Lewis',	'matthewlewis@gmail.com',	'19/05/2024'),
('7',	'Stephanie Hall',	'stephaniehall@gmail.com',	'19/05/2024'),
('8',	'Justin Lopez',	'justinlopez@gmail.com',	'19/05/2024'),
('9',	'Sean Scott',	'seanscott@gmail.com',	'19/05/2024'),
('10',	'Daniel White',	'danielwhite@gmail.com',	'20/06/2024');

--Inserting values into products table.
INSERT INTO products(product_id, product_name, category, price)
VALUES('1',	'Cake',	'Food',	'150'),
('2',	'Soda',	'Drinks',	'100'),
('3',	'Sound System', 'Electronics',	'2000'),
('4',	'Soap',	'Sanitary',	'100'),
('5',	'Car',	'Toys',	'500'),
('6',	'Shirt',	'Clothing',	'500'),
('7',	'Pen',	'Stationery',	'50'),
('8',	'Drill',	'Machinery',	'500'),
('9',	'Bucket',	'Plastics',	'300');

--Inserting values into table orders.
INSERT INTO orders(order_id, customer_id, product_id, quantity, order_date)
VALUES('1',	'1',	'1',	'4', '15/01/2024'),
('2',	'2',	'2',	'2', '10/02/2024'),
('3',	'3', '3',	'1', '22/01/2024'),
('4',	'4',	'4',	'3', '05/03/2024'),
('5',	'5',	'5',	'1', '18/02/2024'),
('6',	'6',	'6',	'5', '12/03/2024'),
('7',	'7',	'7',	'10', '20/02/2024'),
('8',	'8',	'8',	'1', '01/03/2024'),
('9',	'9',	'9',	'1', '28/01/2024'),
('10',	'10',	'5',	'1', '25/02/2024');

--Using select to retrieve all customers.
SELECT * FROM customers;

--Using SELECT to retrieve all products.
SELECT * FROM products;

--Using WHERE to filter products by category.
SELECT product_id, product_name, price
FROM products
WHERE category = 'Food';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Drinks';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Electronics';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Sanitary';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Toys';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Clothing';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Stationery';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Machinery';

SELECT product_id, product_name, price
FROM products
WHERE category = 'Plastics';

--Using ORDER BY to list recent orders by date.
SELECT order_id, customer_id, product_id, quantity, order_date
FROM orders
ORDER BY order_date DESC;

--Using COUNT to find the number of total orders.
SELECT
   product_id,
   COUNT(order_id) AS TotalOrders
FROM
   orders
GROUP BY
   product_id
ORDER BY
   TotalOrders DESC;

--Using SUM() to calculate revenue per product (price × quantity).
SELECT 
    price, quantity  
    SUM (price * quantity) AS total_revenue
FROM 
    orders, products
GROUP BY 
    product_id
ORDER BY 
    total_revenue DESC;

--Using AVG() to find the average product price.
SELECT price, AVG(price)
FROM products
GROUP BY product_id;

--Using INNER JOIN to get detailed order information (with customer and product details).
SELECT 
    customers.customer_id,
    customers.customer_name,
    customers.email,
    orders.order_id,
    orders.order_date,
    orders.quantity,
    products.product_id,
    products.product_name,
    products.price,
    (orders.quantity * products.price) AS TotalCost
FROM 
    orders
INNER JOIN 
    customers ON orders.customer_id = customers.customer_id
INNER JOIN 
    products ON orders.product_id = products.product_id
ORDER BY 
    orders.order_date DESC;

--Using LEFT JOIN to list all customers and include their orders (if any).
SELECT 
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_date,
    products.price
FROM 
    customers
LEFT JOIN 
    orders
ON 
    customers.customer_id = orders.customer_id
ORDER BY 
    customers.customer_id;

--Using LEFT JOIN to show products even if they haven’t been ordered.
SELECT 
    p.product_id,
    p.product_name,
    od.order_id,
    od.quantity
FROM 
    products p
LEFT JOIN 
    orders od
ON 
    p.product_id = od.product_id;




