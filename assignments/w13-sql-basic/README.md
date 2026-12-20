## 1. Môi trường

- Hệ điều hành: Windows 11
- Phiên bản PostgreSQL: PostgreSQL 19.0 on x86_64-windows
- Công cụ: DBeaver 26.1.2, kết nối database 'dma_course' bằng user 'dma'
- Bảng thực hành: 'public.hw13_products' 

## 2. Core A — Hiểu dữ liệu và công cụ

### Câu 1. Phân loại dữ liệu

| Dữ liệu | Loại | Lý do |
|---|---|---|
| Bảng sản phẩm | Có cấu trúc | Dữ liệu nằm trong hàng và cột cố định, mỗi cột có tên và kiểu rõ ràng, truy vấn trực tiếp bằng SQL được. |
| JSON sự kiện website | Bán cấu trúc | Có cặp key–value, có thể lồng nhau nên tự mô tả, nhưng các bản ghi không bắt buộc có cùng bộ trường. |
| Ảnh hóa đơn | Phi cấu trúc | Chỉ là điểm ảnh, thông tin (ngày, số tiền, tên hàng) chưa được tách thành trường nào. |
| Ghi âm cuộc gọi | Phi cấu trúc | Là tín hiệu âm thanh, muốn phân tích phải chuyển thành văn bản hoặc nhãn trước. |

### Câu 2. AI/OCR và hóa đơn

- AI/OCR hỗ trợ bước đọc chữ trong ảnh và trích các trường như ngày, tên hàng, số lượng, thành tiền, để biến dữ liệu phi cấu trúc thành bảng.
- Cần kiểm tra trước khi lưu và dùng SQL vì OCR có thể đọc sai (ví dụ '0' với 'O', nhầm dấu phân cách hàng nghìn) hoặc bỏ sót dòng. SQL chỉ tính đúng trên dữ liệu đã có, không biết dữ liệu đó sai, nên tổng tiền sẽ sai theo. Cách kiểm tra: đối chiếu mẫu vài hóa đơn và so tổng với số trên hóa đơn.

### Câu 3. Vai trò công cụ

| Thành phần | Vai trò |
|---|---|
| DBeaver | Ứng dụng giao diện để viết, chạy SQL và xem kết quả. |
| JDBC driver | Thư viện giúp DBeaver nói chuyện với PostgreSQL. |
| PostgreSQL | Hệ quản trị cơ sở dữ liệu quan hệ: lưu dữ liệu và thực thi câu lệnh. |
| SQL | Ngôn ngữ dùng để yêu cầu PostgreSQL đọc, thêm, sửa, xóa dữ liệu và định nghĩa cấu trúc. |


### Câu 4. CRUD

| Thao tác | Ý nghĩa | Lệnh SQL |
|---|---|---|
| Create | Thêm bản ghi mới | INSERT |
| Read | Đọc dữ liệu | SELECT |
| Update | Sửa bản ghi | UPDATE |
| Delete | Xóa bản ghi | DELETE |


## 3. Thứ tự chạy

1. 01-setup.sql: kiểm tra kết nối → tạo bảng → thêm 8 dòng mẫu → đọc lại.
2. 02-practice.sql: Q1–Q6 → M1–M3 (xem trước, sửa/xóa, kiểm tra sau) → thêm/đổi tên/xóa cột phụ → kiểm tra cuối → Stretch.
3. 03-constraint-tests.sql: chạy riêng từng câu T1–T4 (cố ý gây lỗi).

## 4. Kết quả kiểm tra

Đối chiếu sau khi chạy thật trên máy:

- Kết nối trả về 'dma_course' và 'dma'
- Bảng sau 'CREATE TABLE' có 9 cột, 0 dòng
- Sau 'INSERT' có 8 dòng, 'created_on' được điền, 'is_active = TRUE'
- Q1 và Q5: 8 dòng. Q2: mã 1, 5, 7. Q3: mã 1, 5, 4. Q4: mã 1, 3, 5, 6, 8. Q6: mã 3, 4, 6, 7
- M1, M2, M3 mỗi lần xem trước đều đúng 1 dòng; sau đó còn 7 dòng
- Sau Core F: 9 cột ban đầu, 7 dòng (mã 1–7), không có 'description'/'internal_note'


### Lỗi ràng buộc T1–T4

| Mã | Tình huống | Quy tắc bị vi phạm |
|---|---|---|---|
| T1 | Trùng 'product_id' | Khóa chính | 
| T2 | Trùng 'product_code' | UNIQUE | 
| T3 | 'product_name' là 'NULL | NOT NULL | 
| T4 | 'unit_price' âm | CHECK ('unit_price >= 0') | 


## 5. Khai báo AI

Tool: Claude
AI hỗ trợ phần nào: Core A
Em đã kiểm tra kết quả như thế nào: Kết hợp với tài liệu được tra cứu có ở trên dma_course
