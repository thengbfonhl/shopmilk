-- ====================================================================
-- BƯỚC 6: LẬP TRÌNH PL/SQL THEO NGHIỆP VỤ SHOPMILK
-- Chạy bằng schema SHOPMILK_ADMIN sau khi chạy các script tạo bảng.
-- Các routine này là ví dụ bổ sung ở tầng Oracle, hiện Spring Boot chưa gọi.
-- ====================================================================

SET SERVEROUTPUT ON;

-- 4.3 FUNCTION: Tính tổng tiền chi tiết của một đơn hàng
CREATE OR REPLACE FUNCTION FN_TONG_TIEN_DON_HANG (
    p_order_id IN ORDERS.ID%TYPE
) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(AMOUNT), 0)
    INTO v_total
    FROM ORDER_DETAILS
    WHERE ORDER_ID = p_order_id;

    RETURN v_total;
END;
/

-- 4.2 PROCEDURE: Kiểm tra và trừ tồn kho cho một sản phẩm trong giao dịch đặt hàng.
-- Không COMMIT ở đây; bên gọi quyết định COMMIT/ROLLBACK cùng các thao tác đơn hàng.
CREATE OR REPLACE PROCEDURE PROC_GIAM_TON_KHO (
    p_product_id IN PRODUCTS.ID%TYPE,
    p_quantity   IN NUMBER
) IS
    v_stock PRODUCTS.QUANTITY%TYPE;
BEGIN
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'So luong dat hang phai lon hon 0.');
    END IF;

    SELECT QUANTITY
    INTO v_stock
    FROM PRODUCTS
    WHERE ID = p_product_id
    FOR UPDATE;

    IF v_stock < p_quantity THEN
        RAISE_APPLICATION_ERROR(-20002, 'So luong ton kho khong du.');
    END IF;

    UPDATE PRODUCTS
    SET QUANTITY = QUANTITY - p_quantity
    WHERE ID = p_product_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20003, 'Khong tim thay san pham.');
END;
/

-- 4.2 PROCEDURE: Đồng bộ ORDERS.TOTAL từ các dòng ORDER_DETAILS.
CREATE OR REPLACE PROCEDURE PROC_CAP_NHAT_TONG_DON_HANG (
    p_order_id IN ORDERS.ID%TYPE
) IS
BEGIN
    UPDATE ORDERS
    SET TOTAL = FN_TONG_TIEN_DON_HANG(p_order_id)
    WHERE ID = p_order_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Khong tim thay don hang.');
    END IF;
END;
/

-- 4.4.1 IF: Nhánh kiểm tra số lượng và tồn kho nằm trong PROC_GIAM_TON_KHO.
-- Nếu sai dữ liệu hoặc tồn kho không đủ, procedure phát sinh lỗi và không trừ kho.

-- 4.4.2 WHILE: Tính doanh thu từng tháng cho các đơn đã hoàn thành.
-- Cách nhóm theo số tháng giống truy vấn doanh thu của dashboard.
DECLARE
    v_month   PLS_INTEGER := 1;
    v_revenue NUMBER;
BEGIN
    WHILE v_month <= 12 LOOP
        SELECT NVL(SUM(TOTAL), 0)
        INTO v_revenue
        FROM ORDERS
        WHERE STATUS = 2
          AND EXTRACT(MONTH FROM "DATE") = v_month;

        DBMS_OUTPUT.PUT_LINE(
            'Thang ' || v_month || ': ' || v_revenue || ' VND'
        );
        v_month := v_month + 1;
    END LOOP;
END;
/

-- 4.4.3 EXPLICIT CURSOR: Liệt kê các đơn hàng đang chờ xác nhận (STATUS = 0).
DECLARE
    CURSOR c_pending_orders IS
        SELECT ID, CUSTOMER_NAME, TOTAL, "DATE"
        FROM ORDERS
        WHERE STATUS = 0
        ORDER BY ID DESC;

    v_order_id   ORDERS.ID%TYPE;
    v_customer   ORDERS.CUSTOMER_NAME%TYPE;
    v_total      ORDERS.TOTAL%TYPE;
    v_order_date DATE;
BEGIN
    OPEN c_pending_orders;
    LOOP
        FETCH c_pending_orders
        INTO v_order_id, v_customer, v_total, v_order_date;

        EXIT WHEN c_pending_orders%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'Don #' || v_order_id || ' - ' || v_customer || ' - ' ||
            v_total || ' VND - ' || TO_CHAR(v_order_date, 'DD/MM/YYYY')
        );
    END LOOP;
    CLOSE c_pending_orders;
EXCEPTION
    WHEN OTHERS THEN
        IF c_pending_orders%ISOPEN THEN
            CLOSE c_pending_orders;
        END IF;
        RAISE;
END;
/

-- CÁCH GỌI THỬ (thay ID bằng bản ghi thật; các lệnh thay đổi dữ liệu đang để comment):
-- SELECT FN_TONG_TIEN_DON_HANG(<ID_DON_HANG>) FROM DUAL;
-- BEGIN PROC_CAP_NHAT_TONG_DON_HANG(<ID_DON_HANG>); END;
-- /
-- BEGIN PROC_GIAM_TON_KHO(<ID_SAN_PHAM>, <SO_LUONG>); END;
-- /
-- COMMIT; -- hoặc ROLLBACK; theo kết quả giao dịch
