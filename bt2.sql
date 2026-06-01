USE md2;
-- 1. KHỞI TẠO CẤU TRÚC BẢNG DỮ LIỆU SẢN PHẨM (PRODUCTS)


DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50) NOT NULL
);

-- Thêm dữ liệu mẫu vào bảng
INSERT INTO products (product_name, price, category) VALUES
('iPhone 15 Pro', 28000000.00, 'Điện thoại'),
('Samsung Galaxy S24', 22000000.00, 'Điện thoại'),
('MacBook Air M3', 30000000.00, 'Máy tính'),
('Dell XPS 13', 35000000.00, 'Máy tính'),
('iPad Pro M4', 26000000.00, 'Máy tính bảng');

-- 2. ĐỊNH NGHĨA STORED PROCEDURE VỚI THAM SỐ IN

DROP PROCEDURE IF EXISTS sp_get_products_by_category;

DELIMITER //

CREATE PROCEDURE sp_get_products_by_category(
    IN p_category VARCHAR(50)
)
BEGIN
    -- Lọc danh sách sản phẩm dựa trên giá trị tham số IN truyền vào
    SELECT product_id, product_name, price, category
    FROM products
    WHERE category = p_category;
END //

DELIMIT