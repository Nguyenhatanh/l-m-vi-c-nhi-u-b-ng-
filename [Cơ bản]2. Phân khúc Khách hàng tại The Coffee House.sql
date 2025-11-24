create database coffe;
use coffe;

-- Tạo bảng Khách Hàng

CREATE TABLE KhachHang (

    id_khach_hang INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    email VARCHAR(100)

);

 

-- Tạo bảng Giao Dịch

CREATE TABLE GiaoDich (

    id_giao_dich INT PRIMARY KEY,

    id_khach_hang INT,

    ngay_giao_dich DATE,

    so_tien DECIMAL(10, 2)

);

 

-- Chèn dữ liệu mẫu

INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES

(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),

(2, N'Trần Thị Bình', 'binh.tran@email.com'),

(3, N'Lê Minh Cường', 'cuong.le@email.com'),

(4, N'Phạm Thị Dung', 'dung.pham@email.com');

 

INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES

(1001, 1, '2023-10-25', 150000),

(1002, 3, '2023-10-26', 95000),

(1003, 1, '2023-10-28', 210000);

-- Tạo báo cáo hoạt động tổng thể: Viết truy vấn LEFT JOIN để hiển thị ho_ten, email của TẤT CẢ khách hàng 
-- cùng với id_giao_dich và so_tien của họ.
select k.ho_ten, k.email, g.id_giao_dich, g.so_tien 
from khachhang k
left join giaodich g 
on k.id_khach_hang = g.id_khach_hang;  

-- Trích xuất danh sách khách hàng tích cực: Từ truy vấn trên, hãy lọc để lấy danh sách những khách hàng đã có giao dịch 
-- (id_giao_dich IS NOT NULL). Sắp xếp danh sách này theo so_tien giảm dần để tìm ra những người chi tiêu nhiều nhất.
select k.ho_ten, k.email, g.id_giao_dich, g.so_tien 
from khachhang k
left join giaodich g 
on k.id_khach_hang = g.id_khach_hang
where g.id_giao_dich is not null 
order by g.so_tien DESC; 

-- Trích xuất danh sách khách hàng chưa hoạt động: Cũng từ truy vấn gốc, hãy lọc để lấy danh sách những khách hàng chưa từng 
-- có giao dịch (id_giao_dich IS NULL). Đây là danh sách cho chiến dịch "Chúng tôi nhớ bạn".
select k.ho_ten, k.email, g.id_giao_dich, g.so_tien 
from khachhang k
left join giaodich g 
on k.id_khach_hang = g.id_khach_hang
where g.id_giao_dich is null; 