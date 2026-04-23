-- PHÂN TÍCH
-- Cơ chế Short-circuit (dừng sớm) của EXISTS
-- EXISTS hoạt động như một phép kiểm tra boolean: “Có tồn tại ít nhất 1 bản ghi thỏa điều kiện không?”
-- Vấn đề:
-- Materialization
-- Subquery thường bị thực thi trước → tạo full list (có thể hàng triệu rows)
-- Không short-circuit theo từng row => phải build tập kết quả trước rồi mới so sánh
-- NULL trap (rất nguy hiểm)
-- Nếu Payments.student_id có NULL, toàn bộ NOT IN có thể trả về empty set

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id AND p.payment_date >= '2024-01-01' AND p.payment_date < '2025-01-01'
);