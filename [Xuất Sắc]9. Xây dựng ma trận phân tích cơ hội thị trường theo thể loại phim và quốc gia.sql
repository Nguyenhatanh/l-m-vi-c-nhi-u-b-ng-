
-- 1) Ma trận: tất cả cặp (category, country)
WITH Market_Matrix AS (
SELECT
cat.category_id,
cat.name AS Ten_The_Loai,
ctr.country_id,
ctr.country AS Ten_Quoc_Gia
FROM category cat
CROSS JOIN country ctr
),

-- 2) Hiệu suất thực tế: tổng lượt thuê cho mỗi cặp (category, country)
--    Kết nối: rental -> inventory -> film -> film_category -> category
--              rental -> customer -> address -> city -> country
Real_Performance AS (
SELECT
cat.category_id,
ctr.country_id,
COUNT(r.rental_id) AS So_Luot_Thue
FROM rental r
INNER JOIN inventory i ON r.inventory_id = i.inventory_id
INNER JOIN film f ON i.film_id = f.film_id
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category cat ON fc.category_id = cat.category_id
INNER JOIN customer cust ON r.customer_id = cust.customer_id
INNER JOIN address a ON cust.address_id = a.address_id
INNER JOIN city ci ON a.city_id = ci.city_id
INNER JOIN country ctr ON ci.country_id = ctr.country_id
GROUP BY cat.category_id, ctr.country_id
),

-- 3) (Tùy chọn) Tổng lượt thuê theo thể loại toàn cầu - useful để đánh giá "phổ biến toàn cầu"
Global_Category_Popularity AS (
SELECT
cat.category_id,
cat.name AS Ten_The_Loai,
COUNT(r.rental_id) AS Global_Rentals
FROM rental r
INNER JOIN inventory i ON r.inventory_id = i.inventory_id
INNER JOIN film f ON i.film_id = f.film_id
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category cat ON fc.category_id = cat.category_id
GROUP BY cat.category_id, cat.name
)

-- 4) Kết hợp Ma trận (trái) với Hiệu suất thực tế (phải)
SELECT
mm.Ten_Quoc_Gia,
mm.Ten_The_Loai,
COALESCE(rp.So_Luot_Thue, 0) AS Tong_So_Luot_Thue
FROM Market_Matrix mm
LEFT JOIN Real_Performance rp
ON mm.category_id = rp.category_id
AND mm.country_id = rp.country_id
ORDER BY mm.Ten_Quoc_Gia, mm.Ten_The_Loai;


WITH Market_Matrix AS (
SELECT cat.category_id, cat.name AS Ten_The_Loai, ctr.country_id, ctr.country AS Ten_Quoc_Gia
FROM category cat
CROSS JOIN country ctr
),
Real_Performance AS (
SELECT
cat.category_id,
ctr.country_id,
COUNT(r.rental_id) AS So_Luot_Thue
FROM rental r
INNER JOIN inventory i ON r.inventory_id = i.inventory_id
INNER JOIN film f ON i.film_id = f.film_id
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category cat ON fc.category_id = cat.category_id
INNER JOIN customer cust ON r.customer_id = cust.customer_id
INNER JOIN address a ON cust.address_id = a.address_id
INNER JOIN city ci ON a.city_id = ci.city_id
INNER JOIN country ctr ON ci.country_id = ctr.country_id
GROUP BY cat.category_id, ctr.country_id
),

Global_Category_Popularity AS (
SELECT
cat.category_id,
cat.name AS Ten_The_Loai,
COUNT(r.rental_id) AS Global_Rentals
FROM rental r
INNER JOIN inventory i ON r.inventory_id = i.inventory_id
INNER JOIN film f ON i.film_id = f.film_id
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category cat ON fc.category_id = cat.category_id
GROUP BY cat.category_id, cat.name
)
SELECT
mm.Ten_Quoc_Gia,
mm.Ten_The_Loai,
COALESCE(rp.So_Luot_Thue, 0) AS Tong_So_Luot_Thue,
COALESCE(gcp.Global_Rentals, 0) AS Global_Rentals
FROM Market_Matrix mm
LEFT JOIN Real_Performance rp
ON mm.category_id = rp.category_id
AND mm.country_id = rp.country_id
LEFT JOIN Global_Category_Popularity gcp
ON mm.category_id = gcp.category_id
WHERE COALESCE(rp.So_Luot_Thue, 0) = 0
  -- lọc những thể loại "đã có lượt thuê toàn cầu" nhưng lại 0 tại quốc gia này
AND COALESCE(gcp.Global_Rentals, 0) > 0
ORDER BY gcp.Global_Rentals DESC, mm.Ten_Quoc_Gia
-- Bạn có thể thêm "LIMIT 3" để lấy 3 cơ hội bị bỏ lỡ hàng đầu
;





/*
PHẦN PHÂN TÍCH & ĐỀ XUẤT (GỬI BAN LÃNH ĐẠO)

1) Phương pháp luận (tại sao dùng CROSS JOIN + LEFT JOIN)
- CROSS JOIN giữa category và country tạo ra "ma trận tiềm năng" đầy đủ: mọi cặp (thể loại, quốc gia) có thể xảy ra.
  Điều này giúp chúng ta không chỉ nhìn thấy những cặp đã từng có lượt thuê (dữ liệu hiện có) mà còn phát hiện ra các cặp **không có lượt thuê** — chính là "cơ hội bị bỏ lỡ".
- LEFT JOIN Ma trận với dữ liệu thuê thực tế cho phép giữ lại tất cả cặp tiềm năng và gán 0 cho các cặp không có dữ liệu thuê.
  Nếu chỉ dùng INNER JOIN (chỉ phân tích dữ liệu hiện có), ta sẽ **bỏ qua toàn bộ các cặp không có lượt thuê** và do đó không thể phát hiện lỗ hổng thị trường.
- Kết hợp thêm chỉ số "Global_Rentals" (tổng lượt thuê theo thể loại trên toàn bộ hệ thống) giúp xác định thể loại "hot" toàn cầu mà chưa xuất hiện ở một quốc gia cụ thể — đây là tiêu chí hợp lý để đánh giá cơ hội.

2) Cách xác định 3 "Cơ hội lớn nhất"
- Lý tưởng: chọn những cặp (Thể loại, Quốc gia) thỏa:
    a) Tong_So_Luot_Thue = 0 (hoặc rất thấp),
    b) Global_Rentals cho thể loại đó lớn (cho thấy thể loại này phổ biến nơi khác),
    c) quốc gia đó có quy mô khách hàng/thuê lớn (số lượng khách hàng trong country), hoặc tăng trưởng thị trường khả quan.
- SQL mẫu để liệt kê top 3 cơ hội bị bỏ lỡ:
    - (đã tích hợp trong file trên) thêm `LIMIT 3` vào truy vấn tìm nơi có Tong_So_Luot_Thue = 0 và sắp xếp theo Global_Rentals DESC.
- Vì ở môi trường SQL này tôi không chạy trực tiếp truy vấn, ban lãnh đạo có thể chạy truy vấn bổ sung này trên database để lấy danh sách thực tế 3 cặp.

3) Đề xuất Quy trình Hành động (3 bước thực tế, dễ triển khai hàng quý)
Bước 1 — Phân tích:
  - Chạy báo cáo Ma trận + Real_Performance hàng quý.
  - Lấy Top 5 cặp (Thể loại, Quốc gia) có Tong_So_Luot_Thue = 0 nhưng Global_Rentals lớn (tức là thể loại này chứng tỏ hấp dẫn ở nơi khác).
Bước 2 — Thử nghiệm (Pilot):
  - Chọn 1 cơ hội trong Top 5. Chuẩn bị thử nghiệm gồm:
      • Nhập thêm 5–10 tựa phim thuộc thể loại đó vào kho (inventory) tại 1 cửa hàng (hoặc region) trong quốc gia mục tiêu.
      • Chạy chiến dịch marketing nhỏ (email + khuyến mãi cho thuê đầu tiên) nhắm vào khách hàng ở thành phố/region thử nghiệm.
      • Thiết kế A/B test: với/không có khuyến mãi để đo lift.
  - Thời gian: 4 tuần.
Bước 3 — Đo lường & Mở rộng:
  - Đánh giá KPIs: lượt thuê của thể loại tăng bao nhiêu, tỉ lệ chuyển đổi, doanh thu biên.
  - Nếu lift >= ngưỡng kỳ vọng (ví dụ: +20% lượt thuê cho thể loại đó tại khu vực thử nghiệm), mở rộng nhập thêm trên toàn quốc và tiếp tục theo dõi.
  - Nếu không hiệu quả, phân tích nguyên nhân (không phù hợp khẩu vị, pricing, visibility) rồi thử cơ hội khác.

4) Lưu ý và Các yếu tố cần cân nhắc khi ra quyết định
- Một thể loại có "0 lượt thuê" ở một quốc gia không luôn nghĩa là "cơ hội dễ dàng":
    • Có thể do thiếu inventory (không có tựa phim nào thuộc thể loại đó được nhập), hoặc do ràng buộc bản quyền.
    • Có thể do hệ thống phân phối/hiển thị kém (search, tag, landing page), khách hàng không thể tìm thấy.
    • Văn hóa/khẩu vị địa phương cũng quan trọng — cần tham khảo dữ liệu thị trường bên ngoài.
- Nên kết hợp thêm dữ liệu phi thuê (search logs, trang xem chi tiết phim, lượt click) nếu có, để xác thực nhu cầu tiềm năng trước khi nhập hàng lớn.
- Đo lường chi phí nhập kho và dự trữ (holding cost) so với lợi nhuận kỳ vọng trước khi quyết định nhập bổ sung.

KẾT LUẬN TÓM TẮT:
- Phương pháp CROSS JOIN + LEFT JOIN cung cấp "bức tranh đầy đủ" về tiềm năng từng cặp (thể loại, quốc gia) — rất phù hợp để phát hiện cơ hội bị bỏ lỡ.
- Hành động khuyến nghị: chạy truy vấn liệt kê Top 5 cơ hội bị bỏ lỡ, tiến hành pilot theo quy trình 3 bước (Phân tích → Thử nghiệm → Đo lường & Mở rộng), và bổ sung dữ liệu bổ trợ (search/traffic/bản quyền) vào quyết định.
*/
