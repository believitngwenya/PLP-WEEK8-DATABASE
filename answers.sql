-- 1. Create Database
CREATE DATABASE IF NOT EXISTS ecommerce_store;
USE ecommerce_store;

-- 2. Users Table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Categories Table
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- 4. Products Table
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- 5. Orders Table
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Order_Items Table (Many-to-Many between Orders and Products)
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (order_id, product_id) -- prevent duplicate items in the same order
);



-- 1. Users
INSERT INTO Users (username, email, password) VALUES
('alice', 'alice@example.com', 'password123'),
('bob', 'bob@example.com', 'password456'),
('carol', 'carol@example.com', 'password789');

-- 2. Categories
INSERT INTO Categories (name, description) VALUES
('Electronics', 'Gadgets and electronic devices'),
('Books', 'Fiction and non-fiction books'),
('Clothing', 'Men and Women clothing');

-- 3. Products
INSERT INTO Products (name, description, price, stock_quantity, category_id) VALUES
('Smartphone X', 'Latest smartphone with OLED display', 799.99, 50, 1),
('Laptop Pro', 'High performance laptop', 1299.99, 20, 1),
('Science Fiction Novel', 'Exciting sci-fi story', 19.99, 100, 2),
('T-Shirt', 'Comfortable cotton t-shirt', 9.99, 200, 3);

-- 4. Orders
INSERT INTO Orders (user_id, status, total_amount) VALUES
(1, 'Pending', 819.98), -- Alice orders Smartphone X + T-Shirt
(2, 'Shipped', 19.99);  -- Bob orders Science Fiction Novel

-- 5. Order_Items
INSERT INTO Order_Items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 799.99), -- Alice's Smartphone X
(1, 4, 2, 19.99),  -- Alice's T-Shirts
(2, 3, 1, 19.99);  -- Bob's Novel
