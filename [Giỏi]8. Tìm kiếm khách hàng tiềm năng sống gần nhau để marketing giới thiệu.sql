use sakila;

-- TASK: Tìm các cặp khách hàng khác nhau sống cùng một thành phố
SELECT
CONCAT(c1.first_name, ' ', c1.last_name) AS Ten_Khach_Hang_1,
CONCAT(c2.first_name, ' ', c2.last_name) AS Ten_Khach_Hang_2,
c1.email AS Email_Khach_Hang_1,
city.city AS Ten_Thanh_Pho
FROM customer c1
JOIN address a1 ON c1.address_id = a1.address_id
JOIN city ON a1.city_id = city.city_id
JOIN address a2 ON a2.city_id = city.city_id          
JOIN customer c2 ON c2.address_id = a2.address_id
WHERE c1.customer_id < c2.customer_id                 
ORDER BY city.city, Ten_Khach_Hang_1, Ten_Khach_Hang_2;


/*
PHẦN PHÂN TÍCH VÀ LẬP LUẬN (TRẢ LỜI THEO YÊU CẦU):

1) Hiệu quả của Chiến dịch:
- Đánh giá sơ bộ: Nếu truy vấn trả về một số lượng lớn các cặp khách hàng cùng thành phố, chiến dịch "Cùng xem phim, thêm bạn hiền" có tiềm năng tốt, vì có nhiều cặp hàng xóm/người cùng thành phố có thể dễ tiếp cận nhau và giới thiệu. Ngược lại, nếu số cặp ít, khả năng lan truyền qua giới thiệu theo địa phương sẽ hạn chế.
- Lưu ý: Số cặp chỉ là chỉ báo ban đầu — nó cho thấy cơ sở hạ tầng (số lượng khách hàng chung thành phố) phù hợp, nhưng không đảm bảo họ thực sự là bạn bè hoặc sẽ phản hồi chiến dịch.

2) Rủi ro và Cân nhắc về Quyền riêng tư:
- Lo ngại:
  - Khách hàng có thể cảm thấy bị xâm phạm nếu email đề cập đến "hàng xóm" hoặc "người cùng phố" mà họ không muốn công khai thông tin địa lý.
  - Có nguy cơ tiết lộ thông tin vị trí nếu nội dung mail gợi ý ai đó sống ở đâu (ví dụ: "gửi cho hàng xóm của bạn ở [Tên Thành Phố]").
- Cách làm cho thông điệp vừa hiệu quả vừa tôn trọng:
  - Không hiển thị địa chỉ hoặc dữ liệu vị trí cụ thể trong email; chỉ dùng dữ liệu nội bộ để nhắm mục tiêu gửi.
  - Xin phép rõ ràng: cho khách hàng lựa chọn (opt-in) tham gia chương trình giới thiệu dựa trên vị trí.
  - Dùng thông điệp chung, tích cực: ví dụ "Giới thiệu bạn bè ở cùng khu — nhận ưu đãi" thay vì "Gửi tới hàng xóm của bạn ở [tên phố]".
  - Bao gồm liên kết hủy đăng ký và chính sách bảo mật rõ ràng.

3) Cải tiến phương pháp (tăng khả năng hai người thực sự quen biết nhau):
- Thêm điều kiện gia tăng độ tin cậy (không chỉ cùng thành phố):
  - Cùng thuê chung một bộ phim trong cùng khoảng thời gian (ví dụ: cùng thuê cùng film_id trong 30 ngày) → tăng khả năng họ biết nhau.
  - Cùng có lịch sử thuê các thể loại giống nhau nhiều lần → chỉ ra sở thích chung, khả năng giới thiệu cao hơn.
  - Khoảng cách địa lý chính xác hơn: cùng mã zip/postal code hoặc cùng quận/thôn/xã thay vì toàn thành phố.
  - Thời gian cư trú tương đối: cả hai là khách hàng hoạt động trong cùng khoảng thời gian (ví dụ cùng hoạt động trong 6 tháng gần đây).
  - Số lần ghé cửa hàng hoặc thuê gần nhau địa lý/time → dùng logs check-in/ghi nhận giao dịch.
- Ý tưởng triển khai (không code): xây một "score" cho mỗi cặp dựa trên: (a) cùng zip, (b) cùng thuê cùng phim/loại phim gần đây, (c) tần suất hoạt động tương đồng. Chỉ gửi mail đến các cặp có score cao.

*/
