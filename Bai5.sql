CREATE DATABASE db_session05_bai05;
USE db_session05_bai05;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    total_orders INT NOT NULL CHECK (total_orders > 0)
);

INSERT INTO Users (user_id, user_name, total_orders)
VALUES
(1, 'Nguyễn Văn A', 750),   
(2, 'Trần Thị B', 370),     
(3, 'Phạm Văn C', 140),      
(4, 'Hoàng Thị D', 280),     
(5, 'Vũ Văn E', 150),   
(6, 'Lê Thị F', 670);

SELECT Tên_Khách_Hàng,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;