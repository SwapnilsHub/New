-- Schema for Food Order Management System

CREATE DATABASE IF NOT EXISTS food_order_db;
USE food_order_db;

CREATE TABLE IF NOT EXISTS employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(200),
    department VARCHAR(100),
    dob DATE,
    joining_date DATE
);

CREATE TABLE IF NOT EXISTS food_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    tag VARCHAR(50),
    image_url VARCHAR(255)
);

-- Ensure columns exist on previously created databases
ALTER TABLE food_items ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE food_items ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE food_items ADD COLUMN IF NOT EXISTS tag VARCHAR(50);
ALTER TABLE food_items ADD COLUMN IF NOT EXISTS image_url VARCHAR(255);

CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(200),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    food_item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (food_item_id) REFERENCES food_items(id)
);

-- Seed food items
INSERT INTO food_items (name, description, price, category) VALUES
('Veg Burger', 'Delicious vegetable patty with fresh lettuce and tomatoes', 80.00, 'Burger'),
('Chicken Burger', 'Juicy chicken patty with cheese and crispy lettuce', 120.00, 'Burger'),
('French Fries', 'Crispy golden fries with sea salt', 60.00, 'Burger'),
('Veg Pizza', 'Fresh vegetables with mozzarella cheese on thin crust', 180.00, 'Pizza'),
('Chicken Pizza', 'Grilled chicken with mushrooms and olives', 220.00, 'Pizza'),
('Coke', 'Refreshing cold cola drink', 40.00, 'Beverage'),
('Paneer Pizza', 'Indian cottage cheese with spicy sauce', 200.00, 'Pizza'),
('Cheese Burger', 'Double cheese with special sauce', 150.00, 'Burger'),
('Milk Shake', 'Creamy vanilla milkshake', 70.00, 'Beverage'),
('Ice Cream', 'Vanilla ice cream with chocolate topping', 50.00, 'Dessert')
ON DUPLICATE KEY UPDATE price=VALUES(price);

-- Users table for authentication
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(64) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
