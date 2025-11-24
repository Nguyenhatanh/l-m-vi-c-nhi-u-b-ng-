create database FPT;
use FPT;

CREATE TABLE NhanVien (

    id_nhan_vien INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    chuc_vu NVARCHAR(100),

    id_quan_ly INT

);

 

-- Chèn dữ liệu mẫu

INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES

(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),

(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),

(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),

(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),

(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);



Tạo sơ đồ báo cáo cơ bản: Viết truy vấn SELF JOIN để hiển thị 3 cột: TenNhanVien, ChucVuNhanVien, TenQuanLy.
SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql
ON nv.id_quan_ly = ql.id_nhan_vien;


-- Xem chi tiết một nhóm: Sửa đổi truy vấn trên để chỉ hiển thị những nhân viên báo cáo cho người quản lý có tên là 'Trần Văn Hùng'.
SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql
ON nv.id_quan_ly = ql.id_nhan_vien
where ql.ho_ten = 'Trần Văn Hùng'; 


-- Tạo báo cáo phân cấp chi tiết: Viết một truy vấn mới để hiển thị 4 cột: TenNhanVien, ChucVuNhanVien, TenQuanLy, và ChucVuQuanLy. 
-- Báo cáo này cung cấp cái nhìn đầy đủ nhất về mối quan hệ công việc.
SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy, ql.chuc_vu 
FROM NhanVien nv
LEFT JOIN NhanVien ql
ON nv.id_quan_ly = ql.id_nhan_vien; 