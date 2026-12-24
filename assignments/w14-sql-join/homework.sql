-- File: homework.sql — Bài về nhà tuần 14: Theo dõi các lần nhập hàng
-- Điều kiện bắt đầu: đã kết nối database dma_course bằng user dma, đã có
-- public.dml_products (5 sản phẩm) và public.product_categories (3 danh mục) theo setup Bài 01,
-- chưa có bảng public.stock_receipts từ một lượt làm trước.
-- Cách chạy: bôi chọn và chạy lần lượt từng câu theo đúng thứ tự các phần 0 → 5.
-- Làm lại từ đầu: sao lưu dữ liệu cần giữ, DROP TABLE public.stock_receipts; rồi chạy lại từ phần 2.

-- ===== 0. KIỂM TRA KẾT NỐI =====
SELECT current_database(), current_user;

-- ===== 1. KIỂM TRA HAI BẢNG MẪU TỪ BÀI 01 (chỉ đọc, không reset) =====
-- Cần 5 sản phẩm: Áo, Túi, Mũ mang category_id 1, Bút và Sổ mang category_id 2.
SELECT product_id, product_name, category_id
FROM public.dml_products
ORDER BY product_id;

-- Cần 3 danh mục: 1 Thời trang, 2 Văn phòng phẩm, 3 Gia dụng.
SELECT category_id, category_name, category_description
FROM public.product_categories
ORDER BY category_id;

-- ===== 2. CORE: TẠO BẢNG VÀ NẠP DỮ LIỆU =====
CREATE TABLE public.stock_receipts (
    receipt_id  INTEGER PRIMARY KEY,
    product_id  INTEGER NOT NULL REFERENCES public.dml_products (product_id),
    received_on DATE    NOT NULL,
    quantity    INTEGER NOT NULL CHECK (quantity > 0)
);

INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, '2026-01-05',  6),
    (102, 1, '2026-01-08',  4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08',  8),
    (105, 4, '2026-01-09',  2);

-- Kiểm tra: đúng 5 dòng.
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY receipt_id;

-- ===== 3. CORE: SỬA, XÓA VÀ ĐỌC LẠI =====

-- 3.1 Lần nhập 102 thực tế là 5 chiếc.
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 102;

UPDATE public.stock_receipts
SET quantity = 5
WHERE receipt_id = 102;

-- Đọc lại sau khi sửa (quantity = 5).
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 102;

-- 3.2 Lần nhập 105 bị ghi nhầm, cần xóa.
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 105;

DELETE FROM public.stock_receipts
WHERE receipt_id = 105;

-- Kiểm tra sau: mã 105 không còn (0 dòng).
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 105;

-- Bảng còn 4 lần nhập: 101, 102, 103, 104.
SELECT COUNT(*) AS total_receipts
FROM public.stock_receipts;

-- 3.3 Hai lần nhập gần nhất: ngày mới nhất trước, cùng ngày thì mã lớn hơn trước.
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;

-- ===== 4. CORE: TRẢ LỜI BẰNG JOIN (sau khi đã sửa và xóa ở phần 3) =====

-- Q1: Lịch sử nhập hàng. Bắt đầu từ lần nhập, lấy sản phẩm qua product_id, rồi lấy mô tả danh mục qua category_id.
SELECT r.receipt_id,
       r.received_on,
       p.product_name,
       r.quantity,
       c.category_description
FROM public.stock_receipts AS r
JOIN public.dml_products AS p
    ON r.product_id = p.product_id
JOIN public.product_categories AS c
    ON p.category_id = c.category_id
ORDER BY r.receipt_id;

-- Q2: Tất cả sản phẩm, kèm lần nhập nếu có. LEFT JOIN giữ cả sản phẩm chưa có lần nhập.
SELECT p.product_id,
       p.product_name,
       r.receipt_id,
       r.received_on
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
ORDER BY p.product_id, r.receipt_id;

-- Q3: Sản phẩm chưa có lần nhập nào: giữ các dòng không ghép được ở Q2.
SELECT p.product_id,
       p.product_name
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id;

-- ===== 5. STRETCH: Q2 VIẾT LẠI BẰNG RIGHT JOIN =====
-- Đổi vị trí hai bảng: stock_receipts ở bên trái, dml_products ở bên phải.
SELECT p.product_id,
       p.product_name,
       r.receipt_id,
       r.received_on
FROM public.stock_receipts AS r
RIGHT JOIN public.dml_products AS p
    ON p.product_id = r.product_id
ORDER BY p.product_id, r.receipt_id;
