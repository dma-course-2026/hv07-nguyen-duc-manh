## 1. Chuẩn bị hai bảng từ Bài 01

- Kết nối database `dma_course` bằng user `dma` (`SELECT current_database(), current_user;`).
- Dùng script setup của Bài 01 để có hai bảng mẫu:
  - `public.product_categories`: 3 danh mục (1 Thời trang, 2 Văn phòng phẩm, 3 Gia dụng).
  - `public.dml_products`: 5 sản phẩm (Áo, Túi, Mũ thuộc danh mục 1; Bút, Sổ thuộc danh mục 2).
- Nếu hai bảng đã đúng thì chỉ kiểm tra bằng `SELECT` (phần 1 của `homework.sql`), không chạy lại reset.
- Chỉ tạo thêm `public.stock_receipts`; không sửa hai bảng có sẵn và không sửa `stock_quantity`.

## 2. Thứ tự chạy `homework.sql`

0. Kiểm tra kết nối → 1. Kiểm tra hai bảng mẫu → 2. Tạo và nạp `stock_receipts` (5 dòng) → 3. Sửa mã `102`, xóa mã `105`, lấy 2 lần nhập gần nhất → 4. Q1–Q3 → 5. Stretch (`RIGHT JOIN`).

## 3. Kết quả chính

Đối chiếu với kết quả bạn chạy trên máy (đánh dấu sau khi đã kiểm tra):

- Sau khi nạp: 5 dòng.
- Sau khi sửa mã `102`: `quantity = 5`. Sau khi xóa mã `105`: còn **4 lần nhập** (101, 102, 103, 104).
- Hai lần nhập gần nhất: `104`, rồi `102` (cùng ngày 2026-01-08, mã lớn hơn đứng trước).

| Câu | Số dòng | Kết quả chính |
|---|---:|---|
| Q1 — Lịch sử nhập hàng | 4 | Áo xuất hiện hai lần (mã `101` và `102`); Bút một lần (`103`); Sổ một lần (`104`). Mô tả danh mục lấy từ `product_categories`. |
| Q2 — Tất cả sản phẩm | 6 | 4 dòng có lần nhập và 2 dòng có mã lần nhập `NULL` (Túi, Mũ). |
| Q3 — Sản phẩm chưa có lần nhập | 2 | Túi (`2`) và Mũ (`5`). |
| Stretch — Q2 bằng `RIGHT JOIN` | 6 | Giống Q2 về cột, thứ tự và số dòng. |

## 4. Vì sao Áo xuất hiện hai lần trong Q1?

Một sản phẩm có thể có **nhiều lần nhập**. Áo có hai lần nhập (`101` ngày 2026-01-05 và `102` ngày 2026-01-08), nên khi ghép `stock_receipts` với `dml_products` qua `product_id`, mỗi lần nhập cho ra một dòng kết quả. Mỗi dòng trong Q1 đại diện cho **một lần nhập**, không phải một sản phẩm, nên Áo lặp lại là đúng. Hai dòng đó khác mã lần nhập, ngày nhập và số lượng, nên không phải trùng dữ liệu.

## 5. Ghi chú về Q2, Q3 và Stretch

- Q2 dùng `LEFT JOIN` bắt đầu từ `dml_products` để giữ cả sản phẩm chưa có lần nhập. Nếu dùng `JOIN` thường thì Túi và Mũ sẽ biến mất.
- Q3 lọc `r.receipt_id IS NULL` trên các dòng không ghép được, chứ không dùng `stock_quantity = 0`, vì tồn kho bằng 0 không chứng minh chưa từng có lần nhập được ghi nhận.
- Stretch đổi vị trí hai bảng và dùng `RIGHT JOIN` để vẫn giữ mọi sản phẩm.
