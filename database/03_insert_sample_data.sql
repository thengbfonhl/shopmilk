-- ====================================================================
-- BƯỚC 3: NHẬP DỮ LIỆU MẪU (FAKE DATA ĐẸP, ĐẦY ĐỦ CHO 6 BẢNG SỐ NHIỀU)
-- (Chạy bằng user: shopmilk_admin trên FREEPDB1)
-- ====================================================================

-- 1. Thêm danh mục sản phẩm (CATEGORIES - 6 danh mục)
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa tươi tiệt trùng');
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa chua ăn & uống');
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa bột công thức');
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa hạt dinh dưỡng');
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa đặc & bơ sữa');
INSERT INTO CATEGORIES (NAME) VALUES ('Sữa trái cây & ngũ cốc');

-- 2. Thêm sản phẩm sữa (PRODUCTS - 12 sản phẩm, ảnh sản phẩm từ trang bán lẻ/nhà sản xuất)
INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (1, 'Sữa tươi Vinamilk ít đường 1L', 38000, 120, 'https://suachobeyeu.vn/upload/images/sua-tuoi-tiet-trung-vinamilk-hop-1-lit-it-duong-5.jpg', 340, 'Sữa tươi tiệt trùng 100% nguyên chất, giàu Canxi và Vitamin D3.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (1, 'Sữa tươi TH True Milk không đường 1L', 42000, 95, 'https://bizweb.dktcdn.net/thumb/grande/100/363/523/products/sua-tuoi-tiet-trung-nguyen-chat-khong-duong-th-true-milk-1l.png?v=1621590866977', 415, 'Sữa tươi sạch từ trang trại bò sữa TH, giữ trọn dưỡng chất tự nhiên.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (1, 'Sữa tươi Cô Gái Hà Lan Active 20+ (Thùng 48)', 315000, 40, 'https://down-vn.img.susercontent.com/file/vn-11134207-23030-fq2vocx3doov5b', 260, 'Thùng 48 hộp 180ml tiện lợi cho cả gia đình, bổ sung năng lượng mỗi ngày.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (2, 'Lốc 4 hộp Sữa chua Vinamilk có đường', 28000, 150, 'https://product.hstatic.net/1000246697/product/vmn_co_duong_e93e1e128dfb4f4bb1d54546e2c9a301_master.jpg', 195, 'Lên men tự nhiên với chủng men Bulgaricus hỗ trợ tiêu hóa khỏe mạnh.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (2, 'Sữa chua uống Probi ít đường (Lốc 5 chai)', 35000, 110, 'https://www.lottemart.vn/media/catalog/product/cache/400x400/8/9/8934673303507-1.jpg', 220, 'Bổ sung hàng tỷ lợi khuẩn L.Casei 431 giúp tăng cường đề kháng.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (3, 'Sữa bột Abbott Grow 4 lon 900g', 360000, 55, 'https://product.hstatic.net/1000385128/product/sua_bot_abbott_grow_4_cho_tre_tren_2_tuoi_900gr_7229e32217704628b420aaa07207e3a4_1024x1024.jpg', 510, 'Dinh dưỡng cao cấp hỗ trợ phát triển chiều cao và trí não cho trẻ từ 2 tuổi.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (3, 'Sữa bột Ensure Gold hương vani 850g', 790000, 35, 'https://down-vn.img.susercontent.com/file/sg-11134201-22120-uyjmoh7isalv6d', 480, 'Công thức dinh dưỡng với HMB, đạm chất lượng cao, vitamin và khoáng chất cho người trưởng thành.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (4, 'Sữa đậu nành Fami Canxi (Lốc 6 hộp)', 26000, 200, 'https://cdn.tgdd.vn/Products/Images/2943/80496/bhx/loc-6-hop-sua-dau-nanh-co-duong-fami-canxi-200ml-202407161353213030.jpg', 430, '100% đậu nành chọn lọc, giàu đạm thực vật và Canxi cho xương chắc khỏe.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (4, 'Sữa hạt óc chó 137 Degrees 1L', 89000, 65, 'https://cdn-v2.kidsplaza.vn/media/catalog/product/s/u/sua-hat-oc-cho-nguyen-chat-137-degrees-1000ml-1.jpg', 275, 'Sữa hạt óc chó vị nguyên bản, giàu Omega-3 và không thêm đường mía.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (5, 'Sữa đặc Ông Thọ đỏ lon 380g', 27000, 180, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/423/822/products/sua-dac-co-duong-ong-tho-do-lon-380g-201911071548119343.jpg?v=1624978432037', 310, 'Sánh mịn, thơm béo đậm đà, lý tưởng pha cà phê sữa đá và làm bánh.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (6, 'Sữa trái cây Nutriboost hương cam (Lốc 6)', 54000, 90, 'https://product.hstatic.net/1000288770/product/sua_trai_cay_nutriboost_huong_cam_loc_6_chai_x_297ml_57a2ae3d7f1d495fa90200ff0cf2c37a.jpg', 185, 'Kết hợp sữa New Zealand và nước ép cam tự nhiên bổ sung Vitamin B3, B6.');

INSERT INTO PRODUCTS (CATE_ID, NAME, PRICE, QUANTITY, IMAGE, VIEWS, DESCRIPTION)
VALUES (6, 'Sữa lúa mạch Milo Active Go (Lốc 4 hộp)', 32000, 140, 'https://bizweb.dktcdn.net/thumb/grande/100/036/299/products/thuc-uong-lua-mach-uong-lien-nestle-milo-180ml-loc-4-hop.jpg?v=1574046732863', 390, 'Chiết xuất mầm lúa mạch nguyên cám và cacao giúp bé năng động cả ngày.');

-- 3. Thêm tài khoản người dùng (USERS - 6 tài khoản: 1 Admin + 5 Khách hàng)
-- Mật khẩu mặc định của tất cả tài khoản bên dưới là: 123456 (đã mã hóa BCrypt)
INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Quản Trị', 'Hệ Thống', 'admin@shopmilk.vn', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'admin');

INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Nguyễn Văn', 'An', 'nguyenvanan@gmail.com', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'user');

INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Trần Thị', 'Bình', 'tranbinh@gmail.com', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'user');

INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Lê Hoàng', 'Cường', 'lecuong@gmail.com', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'user');

INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Phạm Thu', 'Dung', 'phamdung@gmail.com', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'user');

INSERT INTO USERS (FIRSTNAME, LASTNAME, MAIL, PASSWORD, ROLE)
VALUES ('Vũ Đức', 'Hải', 'vuhai@gmail.com', '$2a$08$IopNaiayAsl8dgYrB7tUSuJ3uThWjbfuwBoPe92RouL5IFrgKWVBW', 'user');

-- 4. Thêm dữ liệu giỏ hàng mẫu (CART_ITEMS - 6 bản ghi)
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (2, 1, 2);
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (2, 4, 1);
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (3, 6, 1);
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (3, 9, 2);
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (4, 8, 3);
INSERT INTO CART_ITEMS (USER_ID, PRODUCT_ID, QUANTITY) VALUES (5, 12, 2);

-- 5. Thêm đơn hàng (ORDERS - 6 đơn hàng với đầy đủ các trạng thái 0, 1, 2, 3)
INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Nguyễn Văn An', '0901234567', '123 Cầu Giấy, Hà Nội', 104000, TO_DATE('2026-12-01', 'YYYY-MM-DD'), 2);

INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Trần Thị Bình', '0912345678', '45 Lê Lợi, Quận 1, TP.HCM', 402000, TO_DATE('2026-12-02', 'YYYY-MM-DD'), 2);

INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Lê Hoàng Cường', '0987654321', '88 Trần Phú, Hải Châu, Đà Nẵng', 844000, TO_DATE('2026-12-03', 'YYYY-MM-DD'), 2);

INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Phạm Thu Dung', '0978123456', '12 Quang Trung, Ngô Quyền, Hải Phòng', 360000, TO_DATE('2026-12-04', 'YYYY-MM-DD'), 1);

INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Vũ Đức Hải', '0934567890', '56 Nguyễn Huệ, Ninh Kiều, Cần Thơ', 143000, TO_DATE('2026-12-05', 'YYYY-MM-DD'), 0);

INSERT INTO ORDERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS, TOTAL, "DATE", STATUS)
VALUES ('Hoàng Minh Tuấn', '0945678123', '210 Lạch Tray, Lê Chân, Hải Phòng', 54000, TO_DATE('2026-12-05', 'YYYY-MM-DD'), 3);

-- 6. Thêm chi tiết đơn hàng (ORDER_DETAILS - 10 bản ghi, khớp chính xác TOTAL của từng ORDERS)
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (1, 1, 2, 76000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (1, 4, 1, 28000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (2, 2, 1, 42000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (2, 6, 1, 360000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (3, 7, 1, 790000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (3, 10, 2, 54000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (4, 6, 1, 360000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (5, 9, 1, 89000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (5, 11, 1, 54000);
INSERT INTO ORDER_DETAILS (ORDER_ID, PRODUCT_ID, QUANTITY, AMOUNT) VALUES (6, 10, 2, 54000);

COMMIT;

PROMPT Nhập dữ liệu mẫu (fake data) cho 6 bảng thành công!
