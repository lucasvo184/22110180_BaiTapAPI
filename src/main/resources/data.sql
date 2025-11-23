-- Insert sample categories
INSERT INTO categories (name, description) VALUES 
('Điện thoại', 'Danh mục điện thoại di động'),
('Laptop', 'Danh mục máy tính xách tay'),
('Tablet', 'Danh mục máy tính bảng'),
('Tai nghe', 'Danh mục tai nghe và phụ kiện âm thanh'),
('Đồng hồ', 'Danh mục đồng hồ thông minh');

-- Insert sample products
-- Điện thoại
INSERT INTO products (name, description, price, quantity, sold_quantity, category_id, created_at) VALUES 
('iPhone 15 Pro Max', 'Điện thoại Apple cao cấp', 29990000, 50, 120, 1, CURRENT_TIMESTAMP),
('Samsung Galaxy S24 Ultra', 'Điện thoại Samsung flagship', 24990000, 40, 95, 1, CURRENT_TIMESTAMP),
('Xiaomi 14 Pro', 'Điện thoại Xiaomi cao cấp', 19990000, 60, 150, 1, DATEADD('DAY', -2, CURRENT_TIMESTAMP)),
('OPPO Find X7', 'Điện thoại OPPO flagship', 18990000, 35, 80, 1, DATEADD('DAY', -1, CURRENT_TIMESTAMP));

-- Laptop
INSERT INTO products (name, description, price, quantity, sold_quantity, category_id, created_at) VALUES 
('MacBook Pro M3', 'Laptop Apple M3 chip', 45990000, 30, 75, 2, DATEADD('DAY', -3, CURRENT_TIMESTAMP)),
('Dell XPS 15', 'Laptop Dell cao cấp', 32990000, 25, 60, 2, DATEADD('DAY', -4, CURRENT_TIMESTAMP)),
('ASUS ROG Strix', 'Laptop gaming ASUS', 29990000, 20, 110, 2, DATEADD('DAY', -5, CURRENT_TIMESTAMP)),
('HP Spectre x360', 'Laptop HP 2-in-1', 27990000, 15, 45, 2, DATEADD('DAY', -6, CURRENT_TIMESTAMP));

-- Tablet
INSERT INTO products (name, description, price, quantity, sold_quantity, category_id, created_at) VALUES 
('iPad Pro 12.9', 'Tablet Apple cao cấp', 24990000, 40, 90, 3, DATEADD('DAY', -1, CURRENT_TIMESTAMP)),
('Samsung Galaxy Tab S9', 'Tablet Samsung flagship', 19990000, 35, 70, 3, DATEADD('DAY', -2, CURRENT_TIMESTAMP)),
('Xiaomi Pad 6 Pro', 'Tablet Xiaomi', 8990000, 50, 130, 3, CURRENT_TIMESTAMP);

-- Tai nghe
INSERT INTO products (name, description, price, quantity, sold_quantity, category_id, created_at) VALUES 
('AirPods Pro 2', 'Tai nghe không dây Apple', 6990000, 100, 200, 4, DATEADD('DAY', -1, CURRENT_TIMESTAMP)),
('Sony WH-1000XM5', 'Tai nghe chống ồn Sony', 8990000, 60, 140, 4, DATEADD('DAY', -2, CURRENT_TIMESTAMP)),
('Samsung Galaxy Buds2 Pro', 'Tai nghe Samsung', 4990000, 80, 160, 4, CURRENT_TIMESTAMP);

-- Đồng hồ
INSERT INTO products (name, description, price, quantity, sold_quantity, category_id, created_at) VALUES 
('Apple Watch Ultra 2', 'Đồng hồ thông minh Apple', 14990000, 25, 55, 5, DATEADD('DAY', -3, CURRENT_TIMESTAMP)),
('Samsung Galaxy Watch 6', 'Đồng hồ Samsung', 8990000, 30, 65, 5, DATEADD('DAY', -4, CURRENT_TIMESTAMP)),
('Garmin Fenix 7', 'Đồng hồ thể thao Garmin', 19990000, 20, 40, 5, DATEADD('DAY', -5, CURRENT_TIMESTAMP));

