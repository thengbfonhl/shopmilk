-- Run once as shopmilk_admin to align the existing PRODUCTS table with
-- the 100-character name and 255-character description form limits.
ALTER TABLE PRODUCTS MODIFY (
    NAME VARCHAR2(100 CHAR) NOT NULL,
    DESCRIPTION VARCHAR2(255 CHAR)
);
