create database winmart;
use winmart;

-- Tạo bảng Nhà Cung Cấp

CREATE TABLE NhaCungCap (

    id_ncc INT PRIMARY KEY,

    ten_ncc NVARCHAR(100)

);

 

-- Tạo bảng Sản Phẩm

CREATE TABLE SanPham (

    id_sp INT PRIMARY KEY,

    ten_sp NVARCHAR(100),

    id_ncc INT

);

 

-- Tạo bảng Chi Tiết Đơn Hàng

CREATE TABLE ChiTietDonHang (

    id_don_hang INT,

    id_sp INT,

    so_luong INT,

    PRIMARY KEY (id_don_hang, id_sp)

);

 

-- Chèn dữ liệu mẫu

INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES (1, N'Vinamilk'), (2, N'Orion'), (3, N'Acecook');

INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES (101, N'Sữa tươi tiệt trùng', 1), (102, N'Sữa chua Probi', 1), (201, N'Bánh Chocopie', 2), (301, N'Mì Hảo Hảo', 3);

INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES (1001, 101, 5), (1001, 301, 10), (1002, 201, 3), (1003, 102, 12), (1003, 101, 4);

 

-- Tạo báo cáo bán hàng tổng quan: Viết truy vấn kết hợp cả 3 bảng để hiển thị id_don_hang, ten_sp, ten_ncc, và so_luong.
select c.id_don_hang, s.ten_sp, n.ten_ncc
from sanpham s
join nhacungcap n on s.id_ncc = n.id_ncc
join chitietdonhang c on s.id_sp = c.id_sp; 

-- Phân tích một nhà cung cấp cụ thể: Dựa trên báo cáo trên, lọc ra tất cả các giao dịch chỉ liên quan đến nhà cung cấp 'Vinamilk'.
select c.id_don_hang, s.ten_sp, n.ten_ncc
from sanpham s
join nhacungcap n on s.id_ncc = n.id_ncc
join chitietdonhang c on s.id_sp = c.id_sp
where n.ten_ncc = 'Vinamilk'; 

-- Xác định sản phẩm chủ lực: Sửa đổi truy vấn ở nhiệm vụ 2, sắp xếp kết quả theo so_luong bán ra giảm dần. 
-- Điều này giúp xác định sản phẩm nào của Vinamilk đang được bán với số lượng lớn nhất trong các giao dịch.
select c.id_don_hang, s.ten_sp, n.ten_ncc, c.so_luong
from sanpham s
join nhacungcap n on s.id_ncc = n.id_ncc
join chitietdonhang c on s.id_sp = c.id_sp
order by c.so_luong DESC; 