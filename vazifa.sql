-- Active: 1755599654148@@127.0.0.1@3306@dars1
CREATE DATABASE IF NOT EXISTS vazifa1

SHOW DATABASES

USE vazifa1

CREATE TABLE IF NOT EXISTS products(
    id INT(11) PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)

INSERT INTO products (name, category, price, stock) VALUES
("iPhone 13", "Electronics", 900.00, 10),
("Samsung TV 55", "Electronics", 1200.00, 5),
("Nike Shoes", "Fashion", 150.00, 20),
("Adidas T-shirt", "Fashion", 40.00, 30),
("HP Laptop", "Electronics", 700.00, 7)


-- bu tableni tekshirish uchun 
SELECT * FROM products

SELECT name, category, price FROM products 

SELECT * FROM products WHERE price>500

SELECT * FROM products ORDER BY price 

UPDATE products SET price = 170 WHERE name = "Nike Shoes" 

SELECT * FROM products

DELETE FROM products WHERE name = "Adidas T-shirt"

SELECT * FROM products

SELECT * FROM products WHERE name LIKE "S%"

SELECT COUNT(*) AS jami_mahsulotlar FROM products;

SELECT MAX(price) AS eng_qimmat, MIN(price) AS eng_arzon FROM products;

SELECT SUM(price) AS jami_summa FROM products;
