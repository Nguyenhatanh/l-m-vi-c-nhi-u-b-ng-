create database techcombank;
use techcombank;

-- Tạo bảng Khách Hàng

CREATE TABLE KhachHang (

    id_kh INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    kenh_dang_ky NVARCHAR(50),

    id_nguoi_gioi_thieu INT

);

 

-- Chèn dữ liệu mẫu

INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES

(1, N'An', 'Facebook Ads', NULL),

(2, N'Bình', N'Chi nhánh', NULL),

(3, N'Cường', N'Bạn bè giới thiệu', 1),

(4, N'Dũng', 'Google Ads', NULL),

(5, N'Giang', N'Bạn bè giới thiệu', 2),

(6, N'Hương', N'Bạn bè giới thiệu', 1);


-- Xác định nguồn gốc của người giới thiệu: Viết truy vấn `SELF JOIN` để tạo báo cáo gồm 3 cột: 
-- `NguoiDuocGioiThieu`, `NguoiGioiThieu`, và `KenhCuaNguoiGioiThieu`.
select kdgt. id_kh as NguoiDuocGioiThieu, k.id_nguoi_gioi_thieu as NguoiGioiThieu, k.kenh_dang_ky as KenhCuaNguoiGioiThieu
from kdgt.khachhang
self join k.khachhang
on kdgt.id_kh = k.id_nguoi_gioi_thieu; 

SELECT kh.ho_ten AS NguoiDuocGioiThieu, gt.ho_ten AS NguoiGioiThieu, gt.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh
inner JOIN KhachHang gt
ON kh.id_nguoi_gioi_thieu = gt.id_kh;


-- Phân tích hiệu quả của kênh 'Facebook Ads': Từ báo cáo trên, hãy lọc để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người 
-- mà ban đầu đến từ kênh 'Facebook Ads'. Báo cáo này giúp đánh giá ROI của kênh Facebook không chỉ qua khách hàng trực tiếp mà còn qua khách hàng gián tiếp.
SELECT kh.ho_ten AS NguoiDuocGioiThieu, gt.ho_ten AS NguoiGioiThieu, gt.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh
inner JOIN KhachHang gt
ON kh.id_nguoi_gioi_thieu = gt.id_kh
where gt.kenh_dang_ky = 'Facebook Ads'

-- Phân tích hiệu quả của kênh 'Chi nhánh': Tương tự, hãy viết một truy vấn khác để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người mà ban đầu đến từ kênh 'Chi nhánh'.
-- Câu hỏi tư duy (trả lời trong comment SQL): Dựa vào kết quả của nhiệm vụ 2 và 3, kênh nào (`Facebook Ads` hay `Chi nhánh`) dường như tạo ra những người giới thiệu tích cực hơn trong tập dữ liệu mẫu này? Tại sao?
FROM KhachHang kh
inner JOIN KhachHang gt
ON kh.id_nguoi_gioi_thieu = gt.id_kh
where gt.kenh_dang_ky ='Chi nhánh'

-- Nhận xét:
-- Trong dữ liệu mẫu, kênh 'Facebook Ads' tạo ra 2 khách hàng mới (Cường, Hương)
-- thông qua người giới thiệu là An.
-- Trong khi đó, kênh 'Chi nhánh' chỉ tạo ra 1 khách hàng mới (Giang)
-- thông qua người giới thiệu là Bình.
-- Vì vậy, kênh 'Facebook Ads' cho thấy khả năng tạo ra người giới thiệu tích cực hơn
-- do số lượng khách hàng gián tiếp cao hơn.
