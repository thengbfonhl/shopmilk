-- ====================================================================
-- BƯỚC 4: 10 CÂU TRUY VẤN CƠ SỞ DỮ LIỆU SQL TRÊN ORACLE (TIÊU CHÍ STT 3)
-- (Chạy bằng user: shopmilk_admin trên FREEPDB1)
-- ====================================================================

-- CÂU 1 (Truy vấn cơ bản): Lấy danh sách sản phẩm có giá từ 30,000 đến 100,000 VNĐ, sắp xếp giảm dần theo giá
SELECT id, name, price, quantity 
FROM products 
WHERE price BETWEEN 30000 AND 100000 
ORDER BY price DESC;

-- CÂU 2 (Truy vấn cơ bản + tìm kiếm chuỗi): Tìm các sản phẩm có chữ 'Sữa tươi' trong tên
SELECT id, name, price, views 
FROM products 
WHERE UPPER(name) LIKE N'%SỮA TƯƠI%' 
ORDER BY views DESC;

-- CÂU 3 (Kết nối hai bảng INNER JOIN): Liệt kê tên sản phẩm kèm theo tên danh mục tương ứng
SELECT p.id, p.name AS product_name, c.name AS category_name, p.price, p.quantity
FROM products p
INNER JOIN categories c ON p.cate_id = c.id
ORDER BY c.name, p.name;

-- CÂU 4 (Kết nối nhiều bảng): Xem chi tiết các sản phẩm trong từng đơn hàng (khách hàng, sản phẩm, số lượng, thành tiền)
SELECT o.id AS order_id, o.customer_name, o.order_date, p.name AS product_name, od.quantity, od.amount
FROM orders o
JOIN order_details od ON o.id = od.order_id
JOIN products p ON p.id = od.product_id
ORDER BY o.id DESC;

-- CÂU 5 (Thống kê gom nhóm GROUP BY): Đếm số lượng sản phẩm và tính giá trung bình theo từng danh mục
SELECT c.name AS category_name, 
       COUNT(p.id) AS total_products, 
       NVL(AVG(p.price), 0) AS avg_price,
       NVL(SUM(p.quantity), 0) AS total_stock
FROM categories c
LEFT JOIN products p ON c.id = p.cate_id
GROUP BY c.id, c.name
ORDER BY total_products DESC;

-- CÂU 6 (Gom nhóm có điều kiện lọc nhóm HAVING): Tìm các danh mục có tổng số lượng tồn kho lớn hơn 100 sản phẩm
SELECT c.name AS category_name, SUM(p.quantity) AS total_stock
FROM categories c
JOIN products p ON c.id = p.cate_id
GROUP BY c.id, c.name
HAVING SUM(p.quantity) > 100;

-- CÂU 7 (Truy vấn lồng nhau - Subquery đơn): Tìm các sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm trong cửa hàng
SELECT id, name, price 
FROM products 
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- CÂU 8 (Truy vấn con tương quan - Correlated Subquery): Tìm sản phẩm có giá cao nhất trong mỗi danh mục
SELECT p1.id, p1.name, p1.price, p1.cate_id
FROM products p1
WHERE p1.price = (
    SELECT MAX(p2.price) 
    FROM products p2 
    WHERE p2.cate_id = p1.cate_id
);

-- CÂU 9 (Truy vấn tồn tại EXISTS / NOT EXISTS): Tìm những khách hàng trong hệ thống chưa từng mua đơn hàng nào
SELECT u.id, u.firstname || ' ' || u.lastname AS full_name, u.mail
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_name = (u.firstname || ' ' || u.lastname)
);

-- CÂU 10 (Hàm phân tích Window Function của Oracle): Xếp hạng sản phẩm theo số lượng bán ra trong từng đơn hàng bằng DENSE_RANK()
SELECT od.order_id, 
       p.name AS product_name, 
       od.quantity, 
       od.amount,
       DENSE_RANK() OVER (ORDER BY od.quantity DESC) AS rank_quantity
FROM order_details od
JOIN products p ON p.id = od.product_id;

