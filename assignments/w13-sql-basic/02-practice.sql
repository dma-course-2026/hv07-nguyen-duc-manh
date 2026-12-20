-- File: 02-practice.sql
-- Điều kiện bắt đầu: bảng có đúng 8 dòng mẫu từ 01-setup.sql, chưa thực hiện sửa/xóa. Không chạy lại toàn bộ file trên trạng thái đã thay đổi.
-- Cách chạy: phần 1 (Q1 → Q6) → phần 2 (M1 → M3) → phần 3 → phần 4 nếu làm.
-- Bôi chọn và chạy từng câu theo đúng thứ tự trong file.

-- ===== 1. CORE D: ĐỌC DỮ LIỆU BAN ĐẦU =====
-- Chưa chạy UPDATE hoặc DELETE ở giai đoạn này.

-- Q1: Xem danh mục đầy đủ (tất cả cột, mã nội bộ tăng dần).
SELECT *
FROM public.hw13_products
ORDER BY product_id;

-- Q2: Tìm sản phẩm có giá từ 80.000 đồng và còn tồn.
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE unit_price >= 80000
  AND stock_quantity > 0
ORDER BY product_id;

-- Q3: Trong khoảng giá từ 10.000 đến 100.000 (gồm hai đầu mút),
SELECT product_id, product_name, unit_price
FROM public.hw13_products
WHERE unit_price BETWEEN 10000 AND 100000
ORDER BY unit_price DESC, product_id ASC 
LIMIT 3;

-- Q4: Tìm sản phẩm chưa có ghi chú (NULL phải dùng IS NULL, không dùng = NULL).
SELECT product_id, product_name, note
FROM public.hw13_products
WHERE note IS NULL
ORDER BY product_id;

-- Q5: Tính giá trị tồn kho theo đơn giá cho từng sản phẩm (cột tính toán, không lưu vào bảng).
SELECT product_id,
       product_name,
       unit_price,
       stock_quantity,
       unit_price * stock_quantity AS inventory_value
FROM public.hw13_products
ORDER BY product_id;

-- Q6: Tìm sản phẩm thuộc nhóm Văn phòng phẩm hoặc Gia dụng, đồng thời còn tồn.
SELECT product_id, product_name, category, stock_quantity
FROM public.hw13_products
WHERE (category = 'Văn phòng phẩm' OR category = 'Gia dụng')
  AND stock_quantity > 0
ORDER BY product_id;

-- ===== 2. CORE E: SỬA/XÓA SAU KHI ĐÃ XONG Q1–Q6 =====

-- M1: Sản phẩm mã nội bộ 1, đổi giá thành 120000 và tồn kho thành 7.
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

UPDATE public.hw13_products
SET unit_price = 120000,
    stock_quantity = 7
WHERE product_id = 1;

-- Kiểm tra sau (giá 120000, tồn 7).
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

-- M2: Sản phẩm mã nội bộ 2 tạm ngừng bán: is_active = FALSE, không xóa dòng.
SELECT product_id, product_name, is_active
FROM public.hw13_products
WHERE product_id = 2;

UPDATE public.hw13_products
SET is_active = FALSE
WHERE product_id = 2;

-- Kiểm tra sau (dòng vẫn còn, is_active = FALSE).
SELECT product_id, product_name, is_active
FROM public.hw13_products
WHERE product_id = 2;

-- M3: Sản phẩm mã nội bộ 8 là bản ghi thử: chỉ xóa khi mã là 8 VÀ tồn kho bằng 0.
SELECT product_id, product_name, stock_quantity
FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

DELETE FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

-- Kiểm tra sau: mã 8 không còn (0 dòng) và bảng còn 7 dòng.
SELECT product_id, product_name
FROM public.hw13_products
WHERE product_id = 8;

SELECT COUNT(*) AS total_rows
FROM public.hw13_products;

-- ===== 3. CORE F: THAY ĐỔI CỘT VÀ KIỂM TRA CUỐI =====

-- Bước 1: thêm cột description.
ALTER TABLE public.hw13_products
    ADD COLUMN description VARCHAR(200);

-- Bước 2: xem cột mới cùng product_id (7 dòng cũ còn nguyên, description đang NULL).
SELECT product_id, description
FROM public.hw13_products
ORDER BY product_id;

-- Bước 3: đổi tên description thành internal_note rồi kiểm tra tên mới.
ALTER TABLE public.hw13_products
    RENAME COLUMN description TO internal_note;

SELECT product_id, internal_note
FROM public.hw13_products
ORDER BY product_id;

-- Bước 4: xóa riêng cột internal_note (không xóa cột note gốc, không xóa bảng).
ALTER TABLE public.hw13_products
    DROP COLUMN internal_note;

-- Kiểm tra cấu trúc: phải còn đúng 9 cột ban đầu, không có description/internal_note.
SELECT ordinal_position, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'hw13_products'
ORDER BY ordinal_position;

-- Đọc toàn bộ bảng theo product_id tăng dần.
-- Đối chiếu: 7 dòng (mã 1–7), 9 cột, mã 1 giá 120000 tồn 7, mã 2 is_active = FALSE,
-- các dòng còn lại is_active = TRUE, created_on và note giữ nguyên.
SELECT *
FROM public.hw13_products
ORDER BY product_id;

