use sakila; 

SELECT c.name AS Ten_The_Loai, COUNT(r.rental_id) AS So_Luot_Thue
FROM category c
INNER JOIN film_category fc 
ON c.category_id = fc.category_id
INNER JOIN film f 
ON fc.film_id = f.film_id
INNER JOIN inventory i 
ON f.film_id = i.film_id
INNER JOIN rental r 
ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY So_Luot_Thue DESC
LIMIT 5;


SELECT f.title AS Ten_Phim_Chua_Nhap
FROM film f
LEFT JOIN inventory i
ON f.film_id = i.film_id
WHERE i.inventory_id IS NULL;


/* 
PHÂN TÍCH VÀ ĐỀ XUẤT

1. Nhận định về Danh mục (dựa trên Nhiệm vụ 1):
   - Các thể loại nằm trong Top 5 chính là những “đầu kéo doanh thu”. 
   - Do đó, chiến lược nhập hàng nên ưu tiên các thể loại này vì chúng có nhu cầu cao, tăng vòng quay kho và giảm chi phí tồn trữ.
   - Việc tăng tồn kho cho những thể loại thuê nhiều giúp tối ưu hóa tỷ lệ lấp đầy kho và cải thiện doanh thu trên mỗi đơn vị lưu kho.

2. Hành động với “Tồn Kho Chết” (Nhiệm vụ 2):
   - Nhóm phim chưa từng được nhập kho là những phim không góp bất kỳ doanh thu nào.
   - Đề xuất: rà soát lại tính phù hợp của chúng với thị trường, xem có nên nhập thử số lượng nhỏ để test nhu cầu hay loại bỏ khỏi danh mục.
   - Không nên loại bỏ ngay lập tức khỏi hệ thống vì có thể có giá trị trong tương lai hoặc các chiến dịch theo chủ đề.

3. Mở rộng vấn đề — Tại sao phim chưa được nhập kho?
   - Có thể do lỗi quy trình nhập dữ liệu hoặc thiếu đồng bộ giữa bộ phận lập danh mục và kho.
   - Hoặc phim mới được đưa vào danh mục nhưng chưa đến đợt nhập hàng.
   - Hoặc chính sách phân phối của nhà cung cấp không ưu tiên các tựa phim này.
   - Hoặc phim thuộc niche market, công ty chưa muốn phân phối rộng rãi.
*/

