create database tiki;
use tiki;

-- Tạo bảng Sản Phẩm

CREATE TABLE SanPham (

    id_san_pham VARCHAR(10) PRIMARY KEY,

    ten_san_pham NVARCHAR(255),

    danh_muc NVARCHAR(100)

);

 

-- Tạo bảng Kho Hàng

CREATE TABLE KhoHang (

    id_kho INT PRIMARY KEY,

    id_san_pham VARCHAR(10),

    so_luong_ton INT

);

 

-- Chèn dữ liệu mẫu

INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES

('SP001', N'Điện thoại iPhone 15', N'Điện tử'),

('SP002', N'Laptop Dell XPS', N'Điện tử'),

('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');

 

INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES

(1, 'SP001', 50),

(2, 'SP003', 120),

(3, 'SP004', 30),

(4, 'SP005', 15);


-- Tạo báo cáo kiểm toán tổng thể: Viết truy vấn RIGHT JOIN để lấy TẤT CẢ các bản ghi từ KhoHang và thông tin tương ứng từ SanPham. 
-- Hiển thị id_kho, id_san_pham (từ bảng KhoHang), so_luong_ton, và ten_san_pham.
select k.id_kho, k.id_san_pham, k.so_luong_ton, s.ten_san_pham
from khohang k
right join sanpham s
on k.id_san_pham = s.id_san_pham; 

-- Lập danh sách tồn kho hợp lệ: Từ báo cáo trên, lọc ra những dòng có thông tin sản phẩm hợp lệ (ten_san_pham IS NOT NULL). 
-- Đây là danh sách hàng hóa sẵn sàng để bán.
select k.id_kho, k.id_san_pham, k.so_luong_ton, s.ten_san_pham
from khohang k
right join sanpham s
on k.id_san_pham = s.id_san_pham
where s.ten_san_pham is not null; 

Lập danh sách tồn kho cần xử lý: Cũng từ báo cáo tổng thể, lọc ra những dòng không có thông tin sản phẩm 
(ten_san_pham IS NULL). Đây là danh sách "dữ liệu rác" cần gửi cho bộ phận liên quan để điều tra.
select k.id_kho, k.id_san_pham, k.so_luong_ton, s.ten_san_pham
from khohang k
right join sanpham s
on k.id_san_pham = s.id_san_pham
where s.ten_san_pham is null;

