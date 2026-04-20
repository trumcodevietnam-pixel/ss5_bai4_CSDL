/*
Toán tử IN: Hoạt động giống như một bộ lọc tập hợp. Thay vì hỏi 4 lần bằng lệnh OR, SQL chỉ cần kiểm tra xem giá trị trong cột status 
có nằm trong "danh sách đen" mà chúng ta đã liệt kê hay không.
Sắp xếp DESC: Vì đây là danh sách đơn lỗi cần xử lý, em sử dụng ORDER BY order_date DESC để các đơn hàng vừa mới xảy ra lỗi được hiện lên
 đầu tiên, giúp nhân viên CSKH can thiệp kịp thời nhất.
*/
CREATE DATABASE bai4;
USE bai4;
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    status VARCHAR(50), 
    total_amount DECIMAL(10, 2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (customer_name, status, total_amount) VALUES 
('Nguyễn Văn Sơn', 'KHACH_HUY', 150000),
('Trần Thị B', 'THANH_CONG', 200000),
('Lê Văn C', 'BOM_HANG', 50000),
('Phạm Văn D', 'QUAN_DONG_CUA', 120000),
('Hoàng Văn E', 'KHONG_CO_TAI_XE', 300000),
('Đặng Thị F', 'THANH_CONG', 450000);

-- 4. TRUY VẤN TỐI ƯU (Dùng toán tử IN)
SELECT order_id, customer_name, status, created_at
FROM Orders
WHERE status IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC;