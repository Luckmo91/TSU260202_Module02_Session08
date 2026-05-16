DELIMITER // 
CREATE PROCEDURE sp_check_employee_income (
IN nv VARCHAR(255) ,
IN salary DECIMAL (15,2)
)
BEGIN 
  DECLARE thunhap VARCHAR(255);
  IF salary >=15 THEN 
  SET thunhap = 'thunhapcao';
  ELSEIF salary >=8 AND salary < 15 THEN
  SET thunhap = 'thunhaptrungbinh';
    ELSE 
  SET thunhap = 'thunhapthap';
END IF;
SELECT nv AS tennhanvien , thunhap AS mucthunhap;
END//
DELIMITER // 

CALL sp_check_employee_income('Nguyễn Văn A', 16);
  
  
 