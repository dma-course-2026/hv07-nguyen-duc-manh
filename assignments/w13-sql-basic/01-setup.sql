-- File: 01-setup.sql
-- Điều kiện bắt đầu: đã kết nối database dma_course bằng user dma,
-- chưa có bảng public.hw13_products từ một lượt làm trước.
-- Nếu làm lại, xem hướng dẫn ở mục 1 của đề bài, không chạy lặp INSERT.
-- Cách chạy: bôi chọn và chạy lần lượt từng câu từ phần 1 đến phần 4.

-- ===== 1. CORE B: KIỂM TRA KẾT NỐI =====
SELECT
    current_database() AS database_name,
    current_user       AS user_name;

-- ===== 2. CORE B: TẠO BẢNG =====
CREATE TABLE public.hw13_products (
    product_id     INTEGER        PRIMARY KEY,
    product_code   VARCHAR(20)    NOT NULL UNIQUE,
    product_name   VARCHAR(100)   NOT NULL,
    category       VARCHAR(50)    NOT NULL,
    unit_price     NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER        NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    note           TEXT,
    created_on     DATE           NOT NULL DEFAULT CURRENT_DATE,
    is_active      BOOLEAN        NOT NULL DEFAULT TRUE
);

-- Đối chiếu: 9 cột, chưa có dòng dữ liệu (kết quả trống không phải là lỗi).
SELECT * FROM public.hw13_products;

-- ===== 3. CORE C: THÊM DỮ LIỆU MẪU =====
INSERT INTO public.hw13_products
    (product_id, product_code, product_name, category, unit_price, stock_quantity, note)
VALUES
    (1, 'P001', 'Áo',       'Thời trang',      100000,  5, NULL),
    (2, 'P002', 'Túi',      'Thời trang',      150000,  0, 'Mẫu mới'),
    (3, 'P003', 'Bút',      'Văn phòng phẩm',   10000, 10, NULL),
    (4, 'P004', 'Sổ',       'Văn phòng phẩm',   30000,  8, 'Bìa cứng'),
    (5, 'P005', 'Mũ',       'Thời trang',       80000,  3, NULL),
    (6, 'P006', 'Thước',    'Văn phòng phẩm',    5000, 20, NULL),
    (7, 'P007', 'Bình nước','Gia dụng',        120000,  4, 'Giữ nhiệt'),
    (8, 'P008', 'Kẹp giấy', 'Văn phòng phẩm',   10000,  0, NULL);

-- ===== 4. CORE C: KIỂM TRA DỮ LIỆU BAN ĐẦU =====
SELECT *
FROM public.hw13_products
ORDER BY product_id;
