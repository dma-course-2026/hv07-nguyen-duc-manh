-- File: 03-constraint-tests.sql
-- Điều kiện bắt đầu: đã hoàn thành Core trong 02-practice.sql, bảng có đúng 7 dòng với mã 1–7. Chạy riêng từng câu, dự kiến báo lỗi.
-- Các câu INSERT dưới đây CỐ Ý GÂY LỖI để kiểm tra ràng buộc, không phải lỗi chưa sửa của luồng chính.
-- Cách làm: bôi chọn và chạy MỘT câu INSERT, ghi lại thông báo lỗi thực tế vào dòng "Lỗi thực tế",
-- rồi chạy câu SELECT COUNT(*) kèm theo để xác nhận bảng vẫn còn 7 dòng.
-- Nếu DBeaver đang ở chế độ Manual Commit và phiên báo "current transaction is aborted",
-- chạy ROLLBACK; rồi mới làm tiếp (không đổi sang user quản trị).

-- ===== T1: Trùng product_id =====
INSERT INTO public.hw13_products
    (product_id, product_code, product_name, category, unit_price)
VALUES
    (1, 'P101', 'Sản phẩm thử T1', 'Thử nghiệm', 50000);

SELECT COUNT(*) AS total_rows FROM public.hw13_products;  -- dự kiến: 7

-- ===== T2: Trùng product_code =====
INSERT INTO public.hw13_products
    (product_id, product_code, product_name, category, unit_price)
VALUES
    (9, 'P001', 'Sản phẩm thử T2', 'Thử nghiệm', 50000);

SELECT COUNT(*) AS total_rows FROM public.hw13_products;  -- dự kiến: 7

-- ===== T3: product_name là NULL =====
INSERT INTO public.hw13_products
    (product_id, product_code, product_name, category, unit_price)
VALUES
    (10, 'P010', NULL, 'Thử nghiệm', 50000);

SELECT COUNT(*) AS total_rows FROM public.hw13_products;  -- dự kiến: 7

-- ===== T4: unit_price âm =====
INSERT INTO public.hw13_products
    (product_id, product_code, product_name, category, unit_price)
VALUES
    (11, 'P011', 'Sản phẩm thử T4', 'Thử nghiệm', -1000);

SELECT COUNT(*) AS total_rows FROM public.hw13_products;  -- dự kiến: 7
