-- Bài 3
-- Phân tích
-- Bảng ORDERS cần
-- order_id (int) và not null
-- order_date (datetime) và tự động lấy ngày hiện tại làm mặc định
-- total_money (decimal) và not null
-- customer_id (int) và not null
CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(30),
    customer_email VARCHAR(30),
    custommer_age INT CHECK (custommer_age > 0)
);

CREATE TABLE orders (
	order_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_money DECIMAL(10, 2) NOT NULL CHECK (total_money > 0),
    customer_id INT NOT NULL,
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);