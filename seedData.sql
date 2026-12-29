-- PetraRTW Seed Data (Apache Derby)
-- Run order: resetDB.sql (only if tables already exist) -> schema.sql -> seedData.sql
-- Use: ij - connect 'jdbc:derby://localhost:1527/petra;user=petra;password=petra' - run 'seedData.sql'
--
-- Demo logins:
--   Staff    : dzariefAdmin / 123
--   Customers: dzariefIman, ahmad_razak, siti_nur, irfan_m, aisyah_nurul, raj_kumar / password123
-- All personal details below are fake demo data.

-- ===== SALES_ADMIN =====
-- columns: STAFF_ID, STAFF_NAME, USERNAME, PASSWORD, STAFF_EMAIL, STAFF_ADDRESS, STAFF_PHONE_NUM, PROFILE_PICTURE
INSERT INTO SALES_ADMIN (STAFF_ID, STAFF_NAME, USERNAME, PASSWORD, STAFF_EMAIL, STAFF_ADDRESS, STAFF_PHONE_NUM, PROFILE_PICTURE) VALUES (2, 'Dzarief Admin', 'dzariefAdmin', 'mJEZJvp75VrWeNLMwhfcMg==:qv0TF4jpWVvuhamEDpOLq4pvXfAOrVYOIU/Dj5jyIpI=', 'admin@petra.rtw', '1 Jalan Contoh, Shah Alam, Selangor', '012-3456789', NULL);
-- ===== CUSTOMERS =====
-- columns: CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (1, 'Ahmad Razak', 'ahmad_razak', 'aZLJRGTxud/os9fCH+rY1g==:2uJVx9nFGNycuAj+QgaqinlGL2VnZjmC1i2j41tx9os=', 'ahmad.razak@email.com', '12 Jalan Bukit Bintang, Kuala Lumpur', '012-3456789');
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (2, 'Siti Nurhaliza', 'siti_nur', 'kgQYsOClZOJaBNYBxTVReA==:O3lWodw4+yQrIaQKIQLIG/VyoRIyFCyFknRAI2V01Zc=', 'siti.nurhaliza@email.com', '45 Jalan Tun Razak, Kuala Lumpur', '013-4567890');
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (3, 'Muhammad Irfan', 'irfan_m', 'owbl/7It5dHpnbMtjN0ong==:D4yRgCFbDd2rPVTxwpDdq8DkLCQMyZIyGaYPLLHEwdQ=', 'm.irfan@email.com', '88 Jalan Ampang, Kuala Lumpur', '014-5678901');
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (4, 'Nurul Aisyah', 'aisyah_nurul', 'DDdDCkohPrMHX5+j9xT9IQ==:5JVqhWv5xguBRfr3f3lEoeWO82UX3N9hOapqpxmB0DE=', 'nurul.aisyah@email.com', '23 Jalan Masjid India, Kuala Lumpur', '015-6789012');
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (5, 'Raj Kumar', 'raj_kumar', 'bN0sYvoKxgfYLEgBoL0LVA==:Xcd9UNK7QeUIUtiWfZ8e1xSWM8Oq+LdvcZ8dDSw/B1A=', 'raj.kumar@email.com', '67 Jalan Ipoh, Kuala Lumpur', '016-7890123');
INSERT INTO CUSTOMERS (CUST_ID, CUST_NAME, USERNAME, PASSWORD, CUST_EMAIL, CUST_ADDRESS, CUST_PHONE_NUM) VALUES (6, 'Dzarief Iman', 'dzariefIman', 'mZL3kve1MMLs8RILtL6sww==:zmf1T5MGss3EpyPHxZC0gJB6VdFKJTicCW/QHBQztr4=', 'dzarief.demo@email.com', '1 Jalan Contoh, Shah Alam, Selangor', '017-0000000');
-- ===== PRODUCTS =====
-- columns: PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (9, 'Abraham Baju Melayu - Soft Pink', 199.00, 'Cekak Musang collar, long sleeves, button front. Classic Baju Melayu for men.', 'assets/products/AbrahamBajuMelayu-SoftPink.jpg', '2026-11-24 17:48:56.443', 'Petra Essential', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (10, 'Abraham Baju Melayu Teluk Belanga - Butter Peach', 199.00, 'Teluk Belanga style Baju Melayu with round collar and buttoned placket.', 'assets/products/AbrahamBajuMelayuTelukBelanga-ButterPeach.jpg', '2026-11-24 17:48:56.463', 'Petra Essential', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (11, 'Abraham Baju Melayu Teluk Belanga - Dark Olive', 199.00, 'Teluk Belanga style Baju Melayu with round collar and buttoned placket.', 'assets/products/AbrahamBajuMelayuTelukBelanga-DarkOlive.jpg', '2026-11-24 17:48:56.47', 'Petra Essential', 'cloth', 1, 8, 10, 5, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (12, 'Amaya Kurung Kebaya', 419.00, 'Elegant Kurung Kebaya set with modern cut and refined detailing.', 'assets/products/AmayaKurungKebaya.jpg', '2026-11-24 17:48:56.475', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (13, 'Ameena Kurung Pahang', 399.00, 'Classic Kurung Pahang with flowing silhouette and modest elegance.', 'assets/products/AmeenaKurungPahang.jpg', '2026-11-24 17:48:56.482', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (14, 'Aria Tulle Kurung Kedah', 359.00, 'Lightweight tulle fabric Kurung Kedah with layered elegance.', 'assets/products/AriaTulleKurungKedah.jpg', '2026-11-24 17:48:56.489', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (15, 'Arlene Cotton Kurung Kedah', 399.00, 'Premium cotton Kurung Kedah with comfortable fit and timeless style.', 'assets/products/ArleneCottonKurungKedah.jpg', '2026-11-24 17:48:56.493', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (16, 'Ophelia Kurung Pahang', 399.00, 'Graceful Kurung Pahang with refined tailoring and modern elegance.', 'assets/products/OpheliaKurungPahang.jpg', '2026-11-24 17:48:56.498', 'Petra Lebaran 26', 'cloth', 7, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (17, 'Philly Midi Skirt Marla', 169.00, 'Versatile midi skirt in Marla fabric for everyday casual or semi-formal wear.', 'assets/products/phillyMidiSkirtMarla.jpg', '2026-11-24 17:48:56.504', 'Petra Essential', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (18, 'Taneea Ruffled Modern Kebaya', 429.00, 'Slim-cut modern kebaya with ruffled neckline, flare sleeves with gold trimming, godet-style skirt, concealed back zip. Soft Poly Crepe.', 'assets/products/tanneaRuffledModernKebaya.jpg', '2026-11-24 17:48:56.508', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_TITLE, PRODUCT_PRICE, PRODUCT_DESC, PRODUCT_IMAGE, CREATED_TIME, COLLECTION, ITEM_TYPE, SIZE_S, SIZE_M, SIZE_L, SIZE_XL, ADVERTISEMENT_ID) VALUES (19, 'Wayuni Kurung Pahang', 399.00, 'Elegant Kurung Pahang with modern draping and comfortable fit.', 'assets/products/WayuniKurungPahang.jpg', '2026-11-24 17:48:56.512', 'Petra Lebaran 26', 'cloth', 8, 10, 8, 6, NULL);
-- ===== ADVERTISEMENTS =====
-- columns: ADS_ID, ADS_TITLE, ADS_DESC, PRODUCT_IMAGE, PRODUCT_ID, START_DATE, END_DATE, STATUS, CREATED_TIME, UPDATED_TIME, COLLECTION, STAFF_ID
INSERT INTO ADVERTISEMENTS (ADS_ID, ADS_TITLE, ADS_DESC, PRODUCT_IMAGE, PRODUCT_ID, START_DATE, END_DATE, STATUS, CREATED_TIME, UPDATED_TIME, COLLECTION, STAFF_ID) VALUES (1, 'Petra Lebaran 26 Collection', 'Explore our latest Kurung & Kebaya collection - elegant, modern, and ready for Raya. Free shipping on orders above RM200.', 'assets/products/AmayaKurungKebaya.jpg', 12, '2026-07-01', '2026-07-31', 'published', '2026-11-24 18:25:18.864', NULL, 'Petra Lebaran 26', 2);
-- ===== ORDERS =====
-- columns: ORDER_ID, CUST_ID, ORDER_NUM, PAYMENT_METHOD, PAYMENT_GATEWAY, GATEWAY_REF, ITEM_DESC, SIZE, QUANTITY, ITEM_SUB_TOTAL, SHIPPING_FEE, VOUCHER_AMOUNT, TOTAL_PRICE, PRODUCT_IMAGE, CREATED_TIME, PRODUCT_ID, ORDER_STATUS
INSERT INTO ORDERS (ORDER_ID, CUST_ID, ORDER_NUM, PAYMENT_METHOD, PAYMENT_GATEWAY, GATEWAY_REF, ITEM_DESC, SIZE, QUANTITY, ITEM_SUB_TOTAL, SHIPPING_FEE, VOUCHER_AMOUNT, TOTAL_PRICE, PRODUCT_IMAGE, CREATED_TIME, PRODUCT_ID, ORDER_STATUS) VALUES (21, 6, '0015', 'FPX', 'FPX', 'RHB_NOW', 'Ophelia Kurung Pahang x1', 'S', 1, 399.00, 4.50, 0.00, 403.50, 'assets/products/OpheliaKurungPahang.jpg', '2026-11-24 18:10:48.0', 16, 'PAID');
INSERT INTO ORDERS (ORDER_ID, CUST_ID, ORDER_NUM, PAYMENT_METHOD, PAYMENT_GATEWAY, GATEWAY_REF, ITEM_DESC, SIZE, QUANTITY, ITEM_SUB_TOTAL, SHIPPING_FEE, VOUCHER_AMOUNT, TOTAL_PRICE, PRODUCT_IMAGE, CREATED_TIME, PRODUCT_ID, ORDER_STATUS) VALUES (22, 6, '0016', 'FPX', NULL, NULL, 'Amaya Kurung Kebaya x1', 'M', 1, 419.00, 4.50, 0.00, 423.50, 'assets/products/AmayaKurungKebaya.jpg', '2026-11-24 18:25:18.0', 12, 'CANCELLED');
-- ===== PAYMENTS =====
-- columns: PAYMENT_ID, ORDER_ID, ORDER_NUM, PAYMENT_METHOD, GATEWAY, GATEWAY_REF, AMOUNT, CURRENCY, STATUS, ERROR_CODE, ERROR_MESSAGE, PAID_AT, CREATED_TIME, UPDATED_TIME
INSERT INTO PAYMENTS (PAYMENT_ID, ORDER_ID, ORDER_NUM, PAYMENT_METHOD, GATEWAY, GATEWAY_REF, AMOUNT, CURRENCY, STATUS, ERROR_CODE, ERROR_MESSAGE, PAID_AT, CREATED_TIME, UPDATED_TIME) VALUES (2, 21, '0015', 'FPX', 'FPX', 'RHB_NOW', 403.50, 'MYR', 'PAID', NULL, NULL, '2026-11-24 18:10:56.835', '2026-11-24 18:10:48.707', '2026-11-24 18:10:56.835');
INSERT INTO PAYMENTS (PAYMENT_ID, ORDER_ID, ORDER_NUM, PAYMENT_METHOD, GATEWAY, GATEWAY_REF, AMOUNT, CURRENCY, STATUS, ERROR_CODE, ERROR_MESSAGE, PAID_AT, CREATED_TIME, UPDATED_TIME) VALUES (3, 22, '0016', 'FPX', 'FPX', NULL, 423.50, 'MYR', 'VOIDED', 'CHANGED', 'Customer changed payment method', NULL, '2026-11-24 19:18:28.959', '2026-11-24 19:18:39.293');
INSERT INTO PAYMENTS (PAYMENT_ID, ORDER_ID, ORDER_NUM, PAYMENT_METHOD, GATEWAY, GATEWAY_REF, AMOUNT, CURRENCY, STATUS, ERROR_CODE, ERROR_MESSAGE, PAID_AT, CREATED_TIME, UPDATED_TIME) VALUES (4, 22, '0016', 'FPX', 'FPX', NULL, 423.50, 'MYR', 'CANCELLED', NULL, NULL, NULL, '2026-11-24 19:18:39.308', '2026-11-24 19:18:39.327');
-- ===== ISSUES / ISSUE_CHAT / FEEDBACK / CART =====
-- (no sample rows)

-- ===== RESET ID COUNTERS =====
-- The inserts above use fixed IDs. Derby does not move its ID counter past them,
-- so without these lines the app's next insert reuses an existing ID and fails
-- with "duplicate key value" (e.g. when registering a customer or paying).
-- If you add sample rows above, set each value to (highest ID + 1).
ALTER TABLE SALES_ADMIN ALTER COLUMN STAFF_ID RESTART WITH 3;
ALTER TABLE CUSTOMERS ALTER COLUMN CUST_ID RESTART WITH 7;
ALTER TABLE PRODUCTS ALTER COLUMN PRODUCT_ID RESTART WITH 20;
ALTER TABLE ADVERTISEMENTS ALTER COLUMN ADS_ID RESTART WITH 2;
ALTER TABLE ORDERS ALTER COLUMN ORDER_ID RESTART WITH 23;
ALTER TABLE PAYMENTS ALTER COLUMN PAYMENT_ID RESTART WITH 5;
