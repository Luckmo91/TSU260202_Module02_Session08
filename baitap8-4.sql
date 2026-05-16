CREATE TABLE orders (
or_id INT PRIMARY KEY ,
or_price INT NOT NULL
);

DELIMITER //
CREATE PROCEDURE sp_check_order_value(IN tongtien DECIMAL (15,2))
BEGIN 
IF tongtien >=50 THEN 
SELECT 'don hang cao' AS thongbao;
ELSE 
SELECT 'don hang bt' AS thongbao ;
END IF ;
END //
 DELIMITER ;
 
 CALL sp_check_order_value(25);