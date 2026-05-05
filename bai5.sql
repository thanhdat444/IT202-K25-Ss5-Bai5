CREATE DATABASE bai5_db;

USE bai5_db;

CREATE TABLE Users(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (user_name, total_orders) 
VALUES
('An', 0),
('Bình', 3),
('Chi', 5),
('Dũng', 7),
('Hà', 10),
('Long', 600),
('Hùng', 12),
('Lan', 18),
('Linh', 120),
('Minh', 20),
('Ngọc', 25),
('Tâm', 200),
('Phúc', 30),
('Vy', 75),
('Tuấn', 90),
('Khoa', 150),
('Huy', 350);

SELECT user_name AS 'Tên_Khách_Hàng',
	CASE
		WHEN total_orders IS NULL THEN 'Bạc'
		WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE'Bạc'
	END AS Xep_Hang
FROM Users;