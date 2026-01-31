CREATE DATABASE Book_store;

CREATE TABLE customers(
customer_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone_number VARCHAR(20),
address TEXT,
join_date DATE NOT NULL
);
CREATE TABLE books
(
book_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
title VARCHAR(100),
author_fname VARCHAR(100),
author_lname VARCHAR(100),
released_year INT,
stock_quantity INT,
pages INT
);
CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL,
order_date DATE NOT NULL,
total_amount DECIMAL(10, 2) NOT NULL,
shipping_address TEXT,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
order_item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT NOT NULL,
book_id INT NOT NULL,
quantity INT NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (book_id) REFERENCES books(book_id)
);
INSERT INTO customers (first_name, last_name, email, phone_number, address, join_date)
VALUES
('John','Doe', 'johndoe@example.com', '123-456+7890', '123 Elm Street Springfield IL', '2023-01-15'),
('Jane', 'Smith', 'janesmith@email.com', '234-567-8901', '456 Oak Avenue Riverside CA', '2022-12-03'),
('Robert', 'Brown', 'rbrown22@sample.com', '345-678-9012', '789 Pine Road Boulder CO', '2021-09-22'),
('Emily', 'Jobnson', 'emily.j@amotheremail.com', '456-789-0123', '321 Cedar Street Austin TX', '2024-04-11'),
('Michael', 'Davis', 'mike.davis@bookfan.cos', '567-890-1234', '654 Birch Lane Madison WI', '2023-06-27'),
('Sarah', 'Wilson', 'sarahwilson@webmail.com', '678-901-2345', '987 Maple Circle Phoenix AZ', '2023-11-09'),
('David', 'Martinez', 'dmartinez@mailme.com', '789-012-3456', '543 Aspen Drive Miami FL', '2022-08-19');

INSERT INTO books (book_id,title, author_fname, author_lname, released_year, stock_quantity, pages)
VALUES
(101, 'The Namesake', 'Jhumpa', 'Lahini', 2003, 32, 291),
(102, 'Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
(103, 'American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
(104, 'Ihterpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
(105, 'A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
(106, 'The circle', 'Dave', 'Eggers', 2013, 26, 504),
(107, 'The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
(108, 'Just Kids', 'Patti', 'Smith', 2010, 55, 304),
(109, 'A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
(110, 'Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
(111, 'What We Talk About When We Talk About Love Stories', 'Raymond', 'Carver', 1981, 23, 176),
(112, "Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
(113, 'White Noise', 'Don', 'DeLillo', 1985, 49, 320),
(114, 'Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
(115, 'Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
(116, 'Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343);

INSERT INTO orders (customer_id, order_date, total_amount, shipping_address)
VALUES
(1, '2023-02-05', 45.99, '123 Elm Street, Springfield, IL'),
(2, '2023-01-20', 89.50, '456 Oak Avenue, Riverside, CA'),
(3, '2022-11-15', 23.75, '789 Pine Road, Boulder, co'),
(1, '2023-03-12', 60.00, '123 Elm Street, Springfield, IL'),
(1, '2024-05-02', 120.00, '123 Elm Street, Springfield, IL'),
(5, '2023-07-15', 75.80, '654 Birch bane, Madison, WI'),
(2, '2023-08-15', 55.50, '456 Oak Avenue, Riverside, CA'),
(6, '2023-12-01', 56.25, '987 Maple Cirele, Phoenix, AZ'),
(7, '2022-03-22', 39.90, '543 Aspen Drive, Miami, FL'),
(3, '2023-10-05', 45.20, '789 Pine Road, Boulder, co'),
(7, '2023-03-14', 68.40, '543 Aspen Drive, Miami, FL'),
(5, '2023-08-25', 120.75, '654 Birch Lane, Madison, WI'),
(5, '2024-02-11', 32.50, '654 Birch Lane, Madison, WI');

INSERT INTO order_items (order_id, book_id, quantity)
VALUES
(1, 101, 2), -- Order 1 contains 2 copies of Book 101
(1, 102, 1), -- Order 1 contains 1 copy of Book 102
(2, 103, 3), -- Order 2 contains 3 copies of Book 103
(2, 104, 1), -- Order 2 contains 1 copy of Book 104
(3, 105, 4), -- Order 3 contains 4 copies of Book 105
(4, 106, 2), -- Order 4 contains 2 copies of Book 106
(4, 107, 1), -- Order 4 contains 1 copy of Book 107
(5, 108, 3), -- Order 5 contains 3 copies of Book 108
(6, 109, 2), -- Order 6 contains 2 copies of Book 109
(7, 110, 1), -- Order 7 contains 1 copy of Book 110
(8, 111, 5), -- Order 8 contains 5 copies of Book 111
(9, 112, 1); -- Order 9 contains 1 copy of Book 112  

-- DATA MANIPULATION
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM books;

SELECT * FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_items ON order_items.order_id = orders.order_id INNER JOIN books ON books.book_id = order_items.book_id LIMIT 3;

-- RETRIEVE FIRST FIVE ROWS OF THE CUSTOMERS ORDERS SHOWIG THE HIGHEST TOTAL AMOUNT(SORT THE TOTAL AMOUT OF THE FIRST FIVE ROWS)
SELECT * FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id ORDER BY total_amount DESC LIMIT 5;

-- RETRIEVE ORDERS FOR CUSTOMER ID 3 (filter out customer ID 3)
SELECT * FROM orders WHERE customer_id = 3;

-- RETRIEVE ORDERS FOR CUSTOMER ID 3 including the books (filter out customer id 3)
SELECT * FROM orders INNER JOIN order_items ON order_items.order_id = orders.order_id
INNER JOIN books ON books.book_id = order_items.book_id WHERE orders.customer_id = 3;

-- RETRIEVE ORDERS BY SPECIFIC DATE(filter by date 2023-12-01)
SELECT * FROM orders WHERE order_date = '2023-12-01';

-- RETRIEVE ORDERS, ORDER_ITEMS, BOOKS BY SPECIFIC DATE(filter by date 2023-12-01)
SELECT * FROM orders INNER JOIN order_items ON order_items.order_id = orders.order_id
INNER JOIN books ON books.book_id = order_items.book_id WHERE order_date = '2023-12-01';

-- RETRIEVE BOOKS WITH STOCK QUATITY LESS THAN 20(filter book stock quantity <20)
SELECT * FROM books WHERE stock_quantity < 20; 

-- RETRIEVE CUSTOMERS FIRST AND LAST NAME WITH MULTIPLE ORDERS
SELECT customers.customer_id, customers.first_name, customers.last_name, COUNT(orders.order_id) AS Order_count
FROM customers JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name
HAVING  COUNT(orders.order_id)>1;

-- UPDATE CUSTOER ID 4 EMAIL
UPDATE customers SET email = 'emilyjson@gmail.com' WHERE customer_id = 4;
SELECT * FROM customers;

-- INSERT NEW ROWS INTO ORDER ITEMS
INSERT INTO order_items (order_id,book_id,quantity)
VALUES (7, 108, 4);
SELECT * FROM order_items;

-- TO DELETE ROWS(order_items_id 13)
DELETE FROM order_items WHERE order_item_id = 13;