-- Task 8: Stored Procedures and Functions
-- Author: Abdul Salam (alexabdul413@gmail.com)

USE ecommerce;

-- 1️ STORED PROCEDURE: Insert a new user record
DELIMITER //
CREATE PROCEDURE add_new_user (
    IN p_username VARCHAR(100),
    IN p_email VARCHAR(150),
    IN p_password VARCHAR(255),
    IN p_first_name VARCHAR(100),
    IN p_last_name VARCHAR(100)
)
BEGIN
    INSERT INTO users (username, email, password_hash, first_name, last_name)
    VALUES (p_username, p_email, p_password, p_first_name, p_last_name);
END //
DELIMITER ;

-- Example execution:
-- CALL add_new_user('rahul_k', 'rahul@gmail.com', 'securepass', 'Rahul', 'Kumar');


-- 2️ STORED PROCEDURE: Get total order count and amount for a user
DELIMITER //
CREATE PROCEDURE get_user_order_summary (
    IN p_user_id INT
)
BEGIN
    SELECT 
        u.username,
        COUNT(o.order_id) AS total_orders,
        IFNULL(SUM(o.total_amount), 0) AS total_spent
    FROM users u
    LEFT JOIN orders o ON u.user_id = o.user_id
    WHERE u.user_id = p_user_id
    GROUP BY u.username;
END //
DELIMITER ;

-- Example execution:
-- CALL get_user_order_summary(1);


-- 3️ FUNCTION: Calculate total spent by a user
DELIMITER //
CREATE FUNCTION total_spent_by_user(p_user_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total_spent DECIMAL(10,2);
    SELECT IFNULL(SUM(total_amount), 0)
    INTO total_spent
    FROM orders
    WHERE user_id = p_user_id;
    RETURN total_spent;
END //
DELIMITER ;

-- Example:
-- SELECT username, total_spent_by_user(user_id) AS total_spent FROM users;


-- 4️ FUNCTION: Check stock availability of a product
DELIMITER //
CREATE FUNCTION is_product_in_stock(p_product_id INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    DECLARE stock INT;
    SELECT stock_qty INTO stock FROM products WHERE product_id = p_product_id;
    RETURN IF(stock > 0, 'Available', 'Out of Stock');
END //
DELIMITER ;

-- Example:
-- SELECT name, is_product_in_stock(product_id) AS availability FROM products;


-- ✅ End of Task 8 Script
