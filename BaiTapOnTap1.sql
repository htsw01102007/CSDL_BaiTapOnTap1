CREATE DATABASE IF NOT EXISTS db_mini_mart;
USE db_mini_mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type VARCHAR(20) CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(12, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0123456789', 'Hanoi', 'VIP'),
('Tran Thi B', '0987654321', 'HCMC', 'VIP'),
('Le Van C', '0111222333', 'Da Nang', 'Normal'),
('Pham Thi D', '0444555666', 'Hue', 'Normal'),
('Hoang Van E', '0777888999', 'Hai Phong', 'Normal'),
('Ngo Thi F', '0222333444', 'Can Tho', 'Normal'), 
('Vu Van G', '0555666777', 'Vinh', 'Normal');      

INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 1500.00, 20),
('Smartphone SS', 'Electronics', 800.00, 15),
('T-shirt Basic', 'Clothing', 20.00, 100),
('Jeans Slimfit', 'Clothing', 40.00, 50),
('Jacket', 'Clothing', 60.00, 30),
('Harry Potter', 'Books', 15.00, 40),
('Clean Code', 'Books', 35.00, 25),
('Headphones', 'Electronics', 100.00, 50),
('Sneakers', 'Clothing', 80.00, 20),
('Keyboard Mech', 'Electronics', 120.00, 0);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2023-10-01', 'completed'),
(2, '2023-10-02', 'completed'),
(3, '2023-10-03', 'completed'),
(4, '2023-10-04', 'completed'),
(5, '2023-10-05', 'cancelled'); 

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1500.00),
(1, 3, 2, 40.00),
(1, 6, 1, 15.00),
(2, 2, 1, 800.00),
(2, 8, 2, 200.00),
(3, 4, 1, 40.00),
(3, 7, 1, 35.00),
(4, 5, 1, 60.00),
(4, 9, 1, 80.00),
(5, 3, 5, 100.00),
(5, 1, 1, 1500.00),
(5, 2, 1, 800.00);

UPDATE products
SET stock = stock - 5
WHERE id = 1;