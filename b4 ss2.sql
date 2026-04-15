-- Bài 4
-- Cách 1
ALTER TABLE users
MODIFY phone VARCHAR (15);

-- Cách 2
ALTER TABLE users ADD phone_new VARCHAR (15);
UPDATE users SET phone_new = phone;
ALTER TABLE users DROP COLUMN phone;
ALTER TABLE users CHANGE phone_new phone VARCHAR (15);

-- --| Tiêu chí    | Giải pháp 1 (MODIFY)        | Giải pháp 2 (cột mới)        |
-- --| ----------- | --------------------------- | ---------------------------- |
-- --| Độ đơn giản |  Rất đơn giản               |  Phức tạp hơn                |
-- --| Tốc độ      |  Có thể chậm (lock bảng)    |  Chậm nhưng kiểm soát được   |
-- --| Rủi ro      |  Cao (có thể sập hệ thống)  |  Thấp                        |
-- --| Downtime    |  Có thể gây downtime        |  Có thể giảm downtime        |
-- --| Dữ liệu     |  Có thể lỗi nếu đang dùng   |  An toàn hơn                 |