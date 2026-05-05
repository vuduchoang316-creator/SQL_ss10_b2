create database bt2ss10;
use bt2ss10;
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);



DELIMITER //
CREATE PROCEDURE SeedPatients( )
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('@90', i), FLOOR(RAND( )*100), 'Ho Chi Minh City' );
SET i = 1 + 1;
END WHILE;
END //
DELIMITER ;
CALL SeedPatients( );

EXPLAIN  ANALYZE select 
Full_Name, 
Phone,
Age, 
Address
from Patients 
where phone = '@901';

create index idx_phone 
on Patients (phone);

drop index idx_phone on Patients;

-- Nhận xét : ban đầu khi chưa tạo index thì type trả về là All , tất cả điều này cho thấy là nó phải scan qua toàn bộ bản ghi để tìm ra được bản ghi mang số điện thoại cần tìm 0.8-1s
-- Sau khi sử dụng index type về dạng rèf , ladf đã sử dụng index , khi dùng index tgian thực hiện tìm kiém là 0.05-0.1s
-- với tốc độ thêm vào 1000 bản ghi thì khi chưa index sẽ nhanh hơn và chiếm ít tgian hơn : lý do vì khi chưa index sql không cần sắp xếp lại các chỉ mục điều này khiến việc thêm vào sẽ nhanh chóng hơn , ít tgian hơn 
-- sự đánh đổi này khi dùng index sẽ giúp ta truy suấ dữ liêụ nhanh chóng hơn , nhưng mặt trái lại khiến các thao tác DML chậm hơn , mất nhiều tgian hơn .