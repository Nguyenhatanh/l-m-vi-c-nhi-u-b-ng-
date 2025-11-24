create database AlphaBooks;
use AlphaBooks;

CREATE TABLE Sach (

    id_sach INT PRIMARY KEY,

    ten_sach NVARCHAR(255),

    tac_gia NVARCHAR(100),

    gia_ban DECIMAL(10, 2)

);

 

-- Tạo bảng Chi Tiết Đơn Hàng

CREATE TABLE ChiTietDonHang (

    id_chi_tiet INT PRIMARY KEY,

    id_don_hang INT,

    id_sach INT,

    so_luong INT

);

 

-- Chèn dữ liệu mẫu

INSERT INTO Sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES

(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),

(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),

(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),

(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);

 

INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES

(1, 501, 102, 1),

(2, 501, 103, 2),

(3, 502, 101, 1),

(4, 503, 102, 3);


-- Xây dựng báo cáo cơ bản: Viết truy vấn INNER JOIN để hiển thị id_don_hang, ten_sach, so_luong và gia_ban cho tất
 -- cả các mặt hàng đã được bán.
 select c.id_don_hang, s.ten_sach, c.so_luong, s.gia_ban 
 from chitietdonhang c
 join sach s on s.id_sach = c.id_sach ;
 
-- Tính toán doanh thu theo dòng: Mở rộng truy vấn trên. Thêm một cột tính toán mới có tên 
-- là doanh_thu_dong, được tính bằng so_luong * gia_ban.
select c.id_don_hang, s.ten_sach, c.so_luong, (c.so_luong * s.gia_ban) AS doanh_thu_dong
from chitietdonhang c
join sach s on s.id_sach = c.id_sach; 

-- Xác định giao dịch giá trị nhất: Sắp xếp kết quả của báo cáo cuối cùng theo cột doanh_thu_dong giảm 
-- dần để người quản lý có thể thấy ngay những dòng sản phẩm mang lại doanh thu cao nhất trong một lần bán.
select c.id_don_hang, s.ten_sach, c.so_luong, (c.so_luong * s.gia_ban) AS doanh_thu_dong
from chitietdonhang c
join sach s on s.id_sach = c.id_sach
order by doanh_thu_dong DESC; 