-- ====================================================================
-- BƯỚC 4: 10 CÂU TRUY VẤN CƠ SỞ DỮ LIỆU SQL TRÊN ORACLE (TIÊU CHÍ STT 3)
-- (6 bảng số nhiều: CATEGORIES, PRODUCTS, USERS, CART_ITEMS, ORDERS, ORDER_DETAILS)
-- (Chạy bằng user: shopmilk_admin trên FREEPDB1)
-- ====================================================================

-- CÂU 1 (Truy vấn cơ bản): Lấy danh sách sản phẩm có giá từ 30,000 đến 100,000 VNĐ, sắp xếp giảm dần theo giá
SELECT ID, NAME, PRICE, QUANTITY
FROM PRODUCTS
WHERE PRICE BETWEEN 30000 AND 100000
ORDER BY PRICE DESC;

-- CÂU 2 (Truy vấn cơ bản + tìm kiếm chuỗi): Tìm các sản phẩm có chữ 'Sữa tươi' trong tên
SELECT ID, NAME, PRICE, VIEWS
FROM PRODUCTS
WHERE UPPER(NAME) LIKE '%SỮA TƯƠI%'
ORDER BY VIEWS DESC;

-- CÂU 3 (Kết nối hai bảng INNER JOIN): Liệt kê tên sản phẩm kèm theo tên danh mục tương ứng
SELECT p.ID, p.NAME AS PRODUCT_NAME, c.NAME AS CATEGORY_NAME, p.PRICE, p.QUANTITY
FROM PRODUCTS p
INNER JOIN CATEGORIES c ON p.CATE_ID = c.ID
ORDER BY c.NAME, p.NAME;

-- CÂU 4 (Kết nối nhiều bảng): Xem chi tiết các sản phẩm trong từng đơn hàng (khách hàng, ngày đặt, sản phẩm, số lượng, thành tiền)
SELECT o.ID AS ORDER_ID, o.CUSTOMER_NAME, o."DATE" AS ORDER_DATE, p.NAME AS PRODUCT_NAME, od.QUANTITY, od.AMOUNT
FROM ORDERS o
JOIN ORDER_DETAILS od ON o.ID = od.ORDER_ID
JOIN PRODUCTS p ON p.ID = od.PRODUCT_ID
ORDER BY o.ID DESC;

-- CÂU 5 (Thống kê gom nhóm GROUP BY): Đếm số lượng sản phẩm và tính giá trung bình theo từng danh mục
SELECT c.NAME AS CATEGORY_NAME,
       COUNT(p.ID) AS TOTAL_PRODUCTS,
       ROUND(NVL(AVG(p.PRICE), 0), 0) AS AVG_PRICE,
       NVL(SUM(p.QUANTITY), 0) AS TOTAL_STOCK
FROM CATEGORIES c
LEFT JOIN PRODUCTS p ON c.ID = p.CATE_ID
GROUP BY c.ID, c.NAME
ORDER BY TOTAL_PRODUCTS DESC;

-- CÂU 6 (Gom nhóm có điều kiện lọc nhóm HAVING): Tìm các danh mục có tổng số lượng tồn kho lớn hơn 150 sản phẩm
SELECT c.NAME AS CATEGORY_NAME, SUM(p.QUANTITY) AS TOTAL_STOCK
FROM CATEGORIES c
JOIN PRODUCTS p ON c.ID = p.CATE_ID
GROUP BY c.ID, c.NAME
HAVING SUM(p.QUANTITY) > 150;

-- CÂU 7 (Truy vấn lồng nhau - Subquery đơn): Tìm các sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm
SELECT ID, NAME, PRICE
FROM PRODUCTS
WHERE PRICE > (SELECT AVG(PRICE) FROM PRODUCTS)
ORDER BY PRICE DESC;

-- CÂU 8 (Truy vấn con tương quan - Correlated Subquery): Tìm sản phẩm có giá cao nhất trong mỗi danh mục
SELECT p1.ID, p1.NAME, p1.PRICE, p1.CATE_ID
FROM PRODUCTS p1
WHERE p1.PRICE = (
    SELECT MAX(p2.PRICE)
    FROM PRODUCTS p2
    WHERE p2.CATE_ID = p1.CATE_ID
);

-- CÂU 9 (Truy vấn giỏ hàng + người dùng): Thống kê giá trị giỏ hàng hiện tại của từng khách hàng từ bảng CART_ITEMS
SELECT u.ID AS USER_ID,
       u.FIRSTNAME || ' ' || u.LASTNAME AS FULL_NAME,
       u.MAIL,
       COUNT(ci.ID) AS TOTAL_ITEMS,
       NVL(SUM(ci.QUANTITY), 0) AS TOTAL_QTY,
       NVL(SUM(ci.QUANTITY * p.PRICE), 0) AS ESTIMATED_TOTAL
FROM USERS u
LEFT JOIN CART_ITEMS ci ON u.ID = ci.USER_ID
LEFT JOIN PRODUCTS p ON ci.PRODUCT_ID = p.ID
WHERE u.ROLE = 'user'
GROUP BY u.ID, u.FIRSTNAME, u.LASTNAME, u.MAIL
ORDER BY ESTIMATED_TOTAL DESC;

-- CÂU 10 (Hàm phân tích Window Function của Oracle): Xếp hạng các dòng chi tiết đơn hàng theo số lượng từng dòng bằng DENSE_RANK()
SELECT od.ORDER_ID,
       p.NAME AS PRODUCT_NAME,
       od.QUANTITY,
       od.AMOUNT,
       DENSE_RANK() OVER (ORDER BY od.QUANTITY DESC) AS RANK_QUANTITY
FROM ORDER_DETAILS od
JOIN PRODUCTS p ON p.ID = od.PRODUCT_ID;

-- ====================================================================
-- BƯỚC 5: CÁC TRUY VẤN ỨNG DỤNG SPRING DATA JPA (ĐỒNG BỘ REPOSITORY)
-- Các câu dưới đây là SQL Oracle tương ứng với các @Query/derived query
-- trong src/main/java/com/shopmilk/repository.
-- ====================================================================

-- 11. OrderRepo.getMonthlyRevenue(): doanh thu theo tháng của đơn đã hoàn thành
SELECT EXTRACT(MONTH FROM "DATE") AS MONTH_NUM,
       SUM(TOTAL) AS MONTH_REVENUE
FROM ORDERS
WHERE STATUS = 2
GROUP BY EXTRACT(MONTH FROM "DATE")
ORDER BY MONTH_NUM;

-- 12. OrderRepo.getWeeklyRevenue(): doanh thu theo ngày trong tuần (phụ thuộc NLS_TERRITORY)
SELECT TO_NUMBER(TO_CHAR("DATE", 'D')) AS DAY_OF_WEEK,
       SUM(TOTAL) AS DAY_REVENUE
FROM ORDERS
WHERE STATUS = 2
GROUP BY TO_CHAR("DATE", 'D')
ORDER BY DAY_OF_WEEK;

-- 13. ProductRepo.getTopBestSellers(limit): top 5 sản phẩm bán chạy trong đơn hoàn thành
SELECT p.ID, p.NAME, p.IMAGE, SUM(od.QUANTITY) AS TOTAL_SOLD
FROM PRODUCTS p
JOIN ORDER_DETAILS od ON p.ID = od.PRODUCT_ID
JOIN ORDERS o ON o.ID = od.ORDER_ID
WHERE o.STATUS = 2
GROUP BY p.ID, p.NAME, p.IMAGE
ORDER BY TOTAL_SOLD DESC
FETCH FIRST 5 ROWS ONLY;

-- 14. ProductRepo.getProductStockAndSold(limit): tồn kho và số lượng chi tiết đơn hàng
-- Giới hạn đang dùng trong trang thống kê của ứng dụng là 10 sản phẩm.
SELECT p.ID,
       p.NAME,
       p.QUANTITY AS STOCK,
       COALESCE(SUM(od.QUANTITY), 0) AS SOLD
FROM PRODUCTS p
LEFT JOIN ORDER_DETAILS od ON p.ID = od.PRODUCT_ID
LEFT JOIN ORDERS o ON o.ID = od.ORDER_ID AND o.STATUS = 2
GROUP BY p.ID, p.NAME, p.QUANTITY
ORDER BY SOLD DESC
FETCH FIRST 10 ROWS ONLY;

-- 15. OrderRepo.countByStatus(status): đếm đơn hàng theo trạng thái
SELECT COUNT(*) AS ORDER_COUNT
FROM ORDERS
WHERE STATUS = :status;

-- 16. OrderRepo.findByStatusOrderByIdDesc(status): danh sách đơn theo trạng thái mới nhất trước
SELECT *
FROM ORDERS
WHERE STATUS = :status
ORDER BY ID DESC;

-- 17. OrderRepo.findAllByOrderByIdDesc(): toàn bộ đơn hàng mới nhất trước
SELECT *
FROM ORDERS
ORDER BY ID DESC;

-- 18. UserRepo.findUserByEmail(email): tìm tài khoản theo email đăng nhập
SELECT *
FROM USERS
WHERE MAIL = :email;

-- 19. UserRepo.countAllUsers(): đếm tài khoản
SELECT COUNT(*) AS USER_COUNT
FROM USERS;

-- 20. ProductRepo.findByNameContaining(keyword): tìm tên sản phẩm có chứa từ khóa
SELECT *
FROM PRODUCTS
WHERE NAME LIKE '%' || :keyword || '%';

-- 21. ProductRepo.findByPriceBetween(from, to): lọc sản phẩm theo khoảng giá
SELECT *
FROM PRODUCTS
WHERE PRICE BETWEEN :from_price AND :to_price;

-- 22. ProductRepo.findByCategoryId(categoryId): lọc theo danh mục
SELECT *
FROM PRODUCTS
WHERE CATE_ID = :category_id;

-- 23. ProductRepo.findByCategoryIdAndPriceBetween(categoryId, from, to)
SELECT *
FROM PRODUCTS
WHERE CATE_ID = :category_id
  AND PRICE BETWEEN :from_price AND :to_price;

-- 24. ProductRepo.findFirstByNameOrderByIdAsc(name): lấy sản phẩm trùng tên có ID nhỏ nhất
SELECT *
FROM PRODUCTS
WHERE NAME = :product_name
ORDER BY ID ASC
FETCH FIRST 1 ROW ONLY;

-- 25. CategoryRepo.findByNameContaining(keyword): tìm danh mục theo tên
SELECT *
FROM CATEGORIES
WHERE NAME LIKE '%' || :keyword || '%';

-- 26. CartItemRepo.findByUserIdOrderByIdAsc(userId): giỏ hàng của người dùng
SELECT *
FROM CART_ITEMS
WHERE USER_ID = :user_id
ORDER BY ID ASC;

-- 27. CartItemRepo.findByUserIdAndProductId(userId, productId): tìm dòng giỏ hàng
SELECT *
FROM CART_ITEMS
WHERE USER_ID = :user_id
  AND PRODUCT_ID = :product_id;

-- 28. CartItemRepo.deleteByUserId(userId): xóa giỏ hàng của người dùng
DELETE FROM CART_ITEMS
WHERE USER_ID = :user_id;

-- 29. CartItemRepo.deleteByUserIdAndProductId(userId, productId): xóa một sản phẩm khỏi giỏ
DELETE FROM CART_ITEMS
WHERE USER_ID = :user_id
  AND PRODUCT_ID = :product_id;

-- 30. OrderDetailRepo.findByIdOrderId(orderId): chi tiết sản phẩm của một đơn hàng
SELECT *
FROM ORDER_DETAILS
WHERE ORDER_ID = :order_id;
