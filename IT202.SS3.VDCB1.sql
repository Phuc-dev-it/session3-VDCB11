-- 1. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR( 100)
	Category VARCHAR(50),
	OriginalPrice DECIMAL(18, 2)
);

-- 2. Chèn dữ liệu mẫu (Gồm cả Điện tử và Thực phẩm)
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000)
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. ĐOẠN CODE GÂY HỖNG DƯ LIỆU (lỗi của thực tập sinh)
/*
Thiếu mệnh đề WHERE

Phân tích logic (tại sao “bay màu lợi nhuận”)
Trong SQL:
	UPDATE = sửa dữ liệu
	SET = sửa cột nào
	WHERE = sửa ai

Khi KHÔNG có WHERE:
	SQL hiểu là: “Hãy cập nhật TẤT CẢ các dòng trong bảng”
	Điều gì đã xảy ra?
	Câu lệnh trên thực chất là:
		Giảm giá 10% cho toàn bộ sản phẩm 
*/
-- Chỉ giảm giá đồ điện tử
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';
