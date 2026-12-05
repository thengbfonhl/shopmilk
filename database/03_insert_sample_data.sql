-- ====================================================================
-- BƯỚC 3: NHẬP DỮ LIỆU MẪU (TỐI THIỂU 5 BẢN GHI/BẢNG THEO TIÊU CHÍ STT 2)
-- (Chạy bằng user: shopmilk_admin trên FREEPDB1)
-- ====================================================================

-- 1. Thêm danh mục sản phẩm (Categories)
INSERT INTO categories (name) VALUES (N'Sữa tươi tiệt trùng');
INSERT INTO categories (name) VALUES (N'Sữa chua ăn & uống');
INSERT INTO categories (name) VALUES (N'Sữa bột công thức');
INSERT INTO categories (name) VALUES (N'Sữa hạt dinh dưỡng');
INSERT INTO categories (name) VALUES (N'Sữa đặc & bơ sữa');

-- 2. Thêm sản phẩm sữa (Products)
INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (1, N'Sữa tươi Vinamilk ít đường 1L', 38000, 100, 'vinamilk_1l.jpg', 150, N'Sữa tươi tiệt trùng nguyên chất thơm ngon bổ dưỡng.');

INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (1, N'Sữa tươi TH True Milk không đường 1L', 42000, 80, 'th_1l.jpg', 230, N'Sữa tươi sạch từ trang trại bò sữa TH True Milk.');

INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (2, N'Lốc 4 hộp Sữa chua Vinamilk có đường', 28000, 120, 'suachua_vinamilk.jpg', 95, N'Lên men tự nhiên, bổ sung lợi khuẩn tốt cho đường ruột.');

INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (3, N'Sữa bột Abbott Grow 4 lon 900g', 360000, 45, 'abbott_grow.jpg', 310, N'Hỗ trợ phát triển chiều cao, cân nặng và trí não cho trẻ.');

INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (4, N'Sữa đậu nành Fami Canxi lốc 6 hộp', 25000, 200, 'fami_canxi.jpg', 420, N'Giàu đạm thực vật và canxi giúp xương chắc khỏe.');

INSERT INTO products (cate_id, name, price, quantity, image, views, description) 
VALUES (5, N'Sữa đặc Ông Thọ đỏ lon 380g', 26000, 150, 'ong_tho_do.jpg', 180, N'Độ ngọt đậm đà, lý tưởng pha cà phê hoặc làm bánh.');

-- 3. Thêm tài khoản người dùng (Users) - mật khẩu đã hash BCrypt: '123456'
INSERT INTO users (firstname, lastname, mail, password, role) 
VALUES (N'Nguyễn Văn', N'An', 'nguyenvanan@gmail.com', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', 'ROLE_USER');

INSERT INTO users (firstname, lastname, mail, password, role) 
VALUES (N'Trần Thị', N'Bình', 'tranbinh@gmail.com', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', 'ROLE_USER');

INSERT INTO users (firstname, lastname, mail, password, role) 
VALUES (N'Lê Hoàng', N'Cường', 'lecuong@gmail.com', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', 'ROLE_USER');

INSERT INTO users (firstname, lastname, mail, password, role) 
VALUES (N'Phạm Thu', N'Dung', 'phamdung@gmail.com', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', 'ROLE_USER');

INSERT INTO users (firstname, lastname, mail, password, role) 
VALUES (N'Vũ Đức', N'Hải', 'vuhai@gmail.com', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', 'ROLE_USER');

-- 4. Thêm tài khoản quản trị (Admins) - mật khẩu đã hash BCrypt: '123456'
INSERT INTO admins (name, username, password) 
VALUES (N'Nguyễn Quản Trị', 'admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

INSERT INTO admins (name, username, password) 
VALUES (N'Trần Quản Kho', 'kho_admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

INSERT INTO admins (name, username, password) 
VALUES (N'Lê Bán Hàng', 'sales_admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

INSERT INTO admins (name, username, password) 
VALUES (N'Phạm Chăm Sóc KH', 'cskh_admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

INSERT INTO admins (name, username, password) 
VALUES (N'Vũ Kế Toán', 'ketoan_admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

-- 5. Thêm đơn hàng (Orders)
INSERT INTO orders (customer_name, phone_number, address, total, order_date, status) 
VALUES (N'Nguyễn Văn An', '0901234567', N'123 Cầu Giấy, Hà Nội', 76000, TO_DATE('2026-03-01', 'YYYY-MM-DD'), 2);

INSERT INTO orders (customer_name, phone_number, address, total, order_date, status) 
VALUES (N'Trần Thị Bình', '0912345678', N'45 Lê Lợi, TP.HCM', 402000, TO_DATE('2026-03-02', 'YYYY-MM-DD'), 2);

INSERT INTO orders (customer_name, phone_number, address, total, order_date, status) 
VALUES (N'Lê Hoàng Cường', '0987654321', N'88 Trần Phú, Đà Nẵng', 50000, TO_DATE('2026-03-03', 'YYYY-MM-DD'), 1);

INSERT INTO orders (customer_name, phone_number, address, total, order_date, status) 
VALUES (N'Phạm Thu Dung', '0978123456', N'12 Quang Trung, Hải Phòng', 360000, TO_DATE('2026-03-04', 'YYYY-MM-DD'), 0);

INSERT INTO orders (customer_name, phone_number, address, total, order_date, status) 
VALUES (N'Vũ Đức Hải', '0934567890', N'56 Nguyễn Huệ, Cần Thơ', 52000, TO_DATE('2026-03-05', 'YYYY-MM-DD'), 3);

-- 6. Thêm chi tiết đơn hàng (Order Details)
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (1, 1, 2, 76000);
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (2, 2, 1, 42000);
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (2, 4, 1, 360000);
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (3, 5, 2, 50000);
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (4, 4, 1, 360000);
INSERT INTO order_details (order_id, product_id, quantity, amount) VALUES (5, 6, 2, 52000);

COMMIT;

PROMPT Nhập dữ liệu mẫu thành công!

