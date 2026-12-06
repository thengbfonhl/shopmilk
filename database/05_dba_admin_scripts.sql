-- ====================================================================
-- BƯỚC 5: TOÀN BỘ KỊCH BẢN QUẢN TRỊ CSDL ORACLE - DBA (TIÊU CHÍ STT 4 - 5 ĐIỂM)
-- (Thực hiện trên SQL*Plus hoặc SQL Developer với quyền SYSDBA)
-- ====================================================================

-----------------------------------------------------------------------
-- PHẦN 1: QUẢN LÝ INSTANCE (STARTUP, SHUTDOWN, READ ONLY, RESTRICTED SESSION)
-----------------------------------------------------------------------
-- 1.1 Khởi động database qua các giai đoạn (chạy trên SQL*Plus):
-- Giai đoạn 1: Khởi động Instance (chỉ đọc SPFILE/PFILE, cấp phát SGA)
-- STARTUP NOMOUNT;

-- Giai đoạn 2: Mở Control file để liên kết Instance với Database
-- ALTER DATABASE MOUNT;

-- Giai đoạn 3: Mở toàn bộ Datafile và Redo Log để sẵn sàng phục vụ
-- ALTER DATABASE OPEN;

-- 1.2 Các chế độ tắt Database:
-- Tắt an toàn, chờ mọi user ngắt kết nối:
-- SHUTDOWN NORMAL;
-- Tắt chờ kết thúc transaction:
-- SHUTDOWN TRANSACTIONAL;
-- Tắt cưỡng chế ngay lập tức, rollback uncommitted transaction (thông dụng nhất):
-- SHUTDOWN IMMEDIATE;
-- Tắt khẩn cấp (như mất điện đột ngột):
-- SHUTDOWN ABORT;

-- 1.3 Mở Database ở chế độ chỉ đọc (READ ONLY) để chống chỉnh sửa:
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE OPEN READ ONLY;
-- (Kiểm tra lại bằng câu lệnh):
SELECT open_mode FROM v$database;
-- Trả lại trạng thái READ WRITE bình thường:
-- SHUTDOWN IMMEDIATE;
-- STARTUP;

-- 1.4 Đưa Database vào chế độ hạn chế (RESTRICTED SESSION - chỉ cho phép DBA truy cập):
ALTER SYSTEM ENABLE RESTRICTED SESSION;

-- Kiểm tra xem restricted session đã bật chưa:
SELECT logins FROM v$instance; -- Trả về 'RESTRICTED'

-- Tắt chế độ hạn chế:
ALTER SYSTEM DISABLE RESTRICTED SESSION;


-----------------------------------------------------------------------
-- PHẦN 2: QUẢN LÝ TABLESPACE & DATAFILE
-----------------------------------------------------------------------
-- 2.1 Truy vấn thông tin danh sách các Tablespace và Datafile hiện có:
SELECT tablespace_name, status, contents, extent_management 
FROM dba_tablespaces;

SELECT file_id, file_name, tablespace_name, bytes/1024/1024 AS size_mb, autoextensible 
FROM dba_data_files;

-- 2.2 Thêm dung lượng cho Tablespace (Sửa Tablespace):
-- Cách 1: Thay đổi kích thước (Resize) datafile hiện tại:
ALTER DATABASE DATAFILE 'shopmilk_data01.dbf' RESIZE 200M;

-- Cách 2: Thêm một Datafile mới vào Tablespace TBS_SHOPMILK:
ALTER TABLESPACE TBS_SHOPMILK 
ADD DATAFILE 'shopmilk_data02.dbf' SIZE 50M AUTOEXTEND ON NEXT 25M MAXSIZE 500M;

-- 2.3 Bật / Tắt chế độ tự động mở rộng (AUTOEXTEND):
-- Tắt tự động mở rộng:
ALTER DATABASE DATAFILE 'shopmilk_data01.dbf' AUTOEXTEND OFF;

-- Bật lại tự động mở rộng:
ALTER DATABASE DATAFILE 'shopmilk_data01.dbf' AUTOEXTEND ON NEXT 20M MAXSIZE UNLIMITED;

-- 2.4 Di chuyển vị trí Datafile (Datafile Move):
-- Từ Oracle 12c trở đi, có thể di chuyển trực tiếp Online mà không cần shutdown DB:
-- ALTER DATABASE MOVE DATAFILE 'shopmilk_data02.dbf' TO 'D:\Oracle_Backup\shopmilk_data02.dbf';

-- 2.5 Khôi phục Datafile bị mất / lỗi (Recovery Datafile với RMAN):
-- Mở CMD chạy lệnh:
-- rman target /
-- RMAN> RUN {
--          SQL 'ALTER DATABASE DATAFILE ''shopmilk_data01.dbf'' OFFLINE';
--          RESTORE DATAFILE 'shopmilk_data01.dbf';
--          RECOVER DATAFILE 'shopmilk_data01.dbf';
--          SQL 'ALTER DATABASE DATAFILE ''shopmilk_data01.dbf'' ONLINE';
--       }


-----------------------------------------------------------------------
-- PHẦN 3: QUẢN TRỊ NGƯỜI DÙNG, PHÂN QUYỀN VÀ CHỨC DANH (ROLE)
-----------------------------------------------------------------------
-- 3.1 Tạo chức danh / vai trò (ROLE):
CREATE ROLE BAN_HANG_ROLE;
CREATE ROLE QUAN_LY_ROLE;

-- 3.2 Gán quyền cho các Role:
-- Role Bán hàng chỉ được xem sản phẩm và thêm đơn hàng:
GRANT SELECT ON shopmilk_admin.PRODUCTS TO BAN_HANG_ROLE;
GRANT SELECT, INSERT ON shopmilk_admin.ORDERS TO BAN_HANG_ROLE;
GRANT SELECT, INSERT ON shopmilk_admin.ORDER_DETAILS TO BAN_HANG_ROLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON shopmilk_admin.CART_ITEMS TO BAN_HANG_ROLE;

-- Role Quản lý có toàn quyền trên các bảng dữ liệu:
GRANT ALL PRIVILEGES ON shopmilk_admin.PRODUCTS TO QUAN_LY_ROLE;
GRANT ALL PRIVILEGES ON shopmilk_admin.CATEGORIES TO QUAN_LY_ROLE;
GRANT ALL PRIVILEGES ON shopmilk_admin.ORDERS TO QUAN_LY_ROLE;
GRANT ALL PRIVILEGES ON shopmilk_admin.ORDER_DETAILS TO QUAN_LY_ROLE;
GRANT ALL PRIVILEGES ON shopmilk_admin.USERS TO QUAN_LY_ROLE;
GRANT ALL PRIVILEGES ON shopmilk_admin.CART_ITEMS TO QUAN_LY_ROLE;

-- 3.3 Tạo user nhân viên và gán Role:
CREATE USER nhanvien01 IDENTIFIED BY Pass@123
DEFAULT TABLESPACE TBS_SHOPMILK
QUOTA 10M ON TBS_SHOPMILK;

GRANT CREATE SESSION TO nhanvien01;
GRANT BAN_HANG_ROLE TO nhanvien01;

-- 3.4 Thu hồi quyền (REVOKE):
REVOKE BAN_HANG_ROLE FROM nhanvien01;


-----------------------------------------------------------------------
-- PHẦN 4: MINH HỌA XUẤT / NHẬP SCHEMA (DATA PUMP - EXPDP / IMPDP)
-----------------------------------------------------------------------
-- 4.1 Tạo đối tượng DIRECTORY trong Oracle trỏ tới thư mục lưu file backup:
-- (Tạo sẵn thư mục C:\oracle_backup trên máy Windows trước)
CREATE OR REPLACE DIRECTORY DUMP_DIR AS 'C:\oracle_backup';
GRANT READ, WRITE ON DIRECTORY DUMP_DIR TO shopmilk_admin;

-- 4.2 Lệnh EXPORT Schema (chạy trên cửa sổ CMD / PowerShell của Windows):
-- expdp shopmilk_admin/ShopMilk@localhost:1521/FREEPDB1 schemas=SHOPMILK_ADMIN directory=DUMP_DIR dumpfile=shopmilk_schema.dmp logfile=shopmilk_exp.log

-- 4.3 Lệnh IMPORT Schema (chạy trên cửa sổ CMD / PowerShell khi cần phục hồi):
-- impdp shopmilk_admin/ShopMilk@localhost:1521/FREEPDB1 directory=DUMP_DIR dumpfile=shopmilk_schema.dmp logfile=shopmilk_imp.log table_exists_action=replace

