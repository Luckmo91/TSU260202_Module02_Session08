CREATE TABLE employees (
em_id INT PRIMARY KEY ,
em_name VARCHAR(255) NOT NULL ,
em_salary DECIMAL(15,2) NOT NULL 
);

DELIMITER //
CREATE PROCEDURE sp_get_avg_salary()
BEGIN 
 DECLARE avg_sal DECIMAL(15,2);
 SELECT AVG(em_salary) INTO avg_sal FROM employees ;
 SELECT avg_sal AS `Luongtb` ;
 END //
 DELIMITER ;
 
 CALL sp_get_avg_salary();