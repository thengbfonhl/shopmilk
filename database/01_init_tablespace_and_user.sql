-- ====================================================================
-- BƯỚC 1: KHỞI TẠO TABLESPACE VÀ USER TRÊN ORACLE 26ai / 23ai FREE
-- (Chạy bằng user SYS hoặc SYSTEM với quyền SYSDBA trên SQL Developer / SQL*Plus)
-- ====================================================================

-- 1. Chuyển phiên làm việc vào Pluggable Database (PDB) mặc định
ALTER SESSION SET CONTAINER = FREEPDB1;

-- 2. Kiểm tra trạng thái PDB (phải ở trạng thái READ WRITE)
SELECT name, open_mode FROM v$pdbs WHERE name = 'FREEPDB1';

-- 3. Tạo TABLESPACE mới hoàn toàn: TBS_SHOPMILK
-- Lưu ý: Dung lượng khởi tạo 100MB, tự động mở rộng thêm 50MB khi đầy
CREATE TABLESPACE TBS_SHOPMILK
DATAFILE 'D:\dbfree\oracle\shopmilk_data01.dbf' SIZE 100M 
AUTOEXTEND ON NEXT 50M MAXSIZE UNLIMITED;

-- 4. Tạo USER mới shopmilk_admin
-- Gán Default Tablespace là TBS_SHOPMILK và cấp Quota không giới hạn
CREATE USER shopmilk_admin IDENTIFIED BY ShopMilk
DEFAULT TABLESPACE TBS_SHOPMILK
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON TBS_SHOPMILK;

-- 5. Cấp các quyền cơ bản và cần thiết cho shopmilk_admin
GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE SEQUENCE, CREATE PROCEDURE TO shopmilk_admin;

-- Thông báo hoàn tất
PROMPT Khởi tạo Tablespace TBS_SHOPMILK và User shopmilk_admin thành công!

