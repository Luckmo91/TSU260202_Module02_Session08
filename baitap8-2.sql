CREATE TABLE products (
pro_id INT PRIMARY KEY ,
pro_name VARCHAR(255) NOT NULL ,
pro_price DECIMAL (15,2) NOT NULL ,
pro_cate VARCHAR(100) NOT NULL
) ;

DELIMITER //
CREATE PROCEDURE sp_get_products_by_category(IN input_category VARCHAR(255))
BEGIN
 SELECT * FROM products 
 WHERE pro_cate = input_category ;
 END //
 DELIMITER ;
 
 CALL sp_get_products_by_category('dienthoai');