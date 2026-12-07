-- Chạy một lần trên database ShopMilk đã được tạo trước đó.
-- Đơn cũ giữ USER_ID = NULL vì không có thông tin tài khoản đáng tin cậy để gán.
ALTER TABLE ORDERS ADD (USER_ID NUMBER(10));

ALTER TABLE ORDERS ADD CONSTRAINT FK_ORDERS_USER
    FOREIGN KEY (USER_ID) REFERENCES USERS(ID) ON DELETE SET NULL;

CREATE INDEX IDX_ORDERS_USER_DATE ON ORDERS (USER_ID, "DATE" DESC, ID DESC);
