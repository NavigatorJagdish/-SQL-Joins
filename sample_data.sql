
-- Synthetic Sakila-style tables for question 10.
CREATE TABLE customer (
    customer_id INT PRIMARY KEY, first_name VARCHAR(50), last_name VARCHAR(50), email VARCHAR(120)
);
CREATE TABLE payment (
    payment_id INT PRIMARY KEY, customer_id INT NOT NULL, amount DECIMAL(10,2), payment_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);
CREATE TABLE store (store_id INT PRIMARY KEY);
CREATE TABLE category (category_id INT PRIMARY KEY, name VARCHAR(50));
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY, film_id INT NOT NULL, store_id INT NOT NULL,
    FOREIGN KEY (store_id) REFERENCES store(store_id)
);
CREATE TABLE film_category (
    film_id INT NOT NULL, category_id INT NOT NULL, PRIMARY KEY (film_id, category_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);
CREATE TABLE rental (
    rental_id INT PRIMARY KEY, inventory_id INT NOT NULL, customer_id INT NOT NULL, rental_date DATE,
    FOREIGN KEY (inventory_id) REFERENCES inventory(inventory_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

INSERT INTO customer VALUES (1, 'Lina', 'Rao', 'lina@example.com'), (2, 'Emi', 'Shah', 'emi@example.com');
INSERT INTO payment VALUES
    (1, 1, 7.50, '2023-07-05'), (2, 2, 9.00, '2023-07-15'),
    (3, 1, 4.00, '2023-08-01'), (4, 2, 3.00, '2024-01-01');
INSERT INTO store VALUES (1), (2), (3);
INSERT INTO category VALUES (1, 'Animation'), (2, 'Drama'), (3, 'Documentary');
INSERT INTO inventory VALUES
    (1, 201, 1), (2, 201, 1), (3, 202, 1), (4, 203, 2), (5, 201, 2);
INSERT INTO film_category VALUES (201, 1), (202, 2), (203, 3);
INSERT INTO rental VALUES
    (1, 1, 1, '2023-07-03'), (2, 2, 1, '2023-07-04'),
    (3, 1, 1, '2023-07-05'), (4, 2, 1, '2023-07-06'),
    (5, 1, 1, '2023-07-07'), (6, 2, 1, '2023-07-08'),
    (7, 1, 1, '2023-07-09'), (8, 2, 1, '2023-07-10'),
    (9, 1, 1, '2023-07-11'), (10, 2, 1, '2023-07-12'),
    (11, 1, 1, '2023-07-13'), (12, 4, 2, '2023-07-14'),
    (13, 2, 2, '2023-01-01');
