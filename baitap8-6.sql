DELIMITER // 
CREATE PROCEDURE sp_classify_student(
IN diemtb DECIMAL(10,2) ,
OUT hocluc VARCHAR(100)
)
BEGIN 
DECLARE ketqua VARCHAR(50);

CASE
 WHEN diemtb > 8 THEN
  SET ketqua = 'gioi';
  WHEN diemtb >= 6.5 AND diemtb < 8 THEN
  SET ketqua = 'kha';
   WHEN diemtb >= 5 AND diemtb < 6.5 THEN
  SET ketqua = 'trungbinh';
  ELSE 
  SET ketqua = 'yeu' ;
  END CASE ;
  SET hocluc = ketqua ;
  END// 
DELIMITER ;

CALL sp_classify_student(8.5, @kq_xep_loai);
SELECT @kq_xep_loai AS xep_loai_hoc_luc;



  
  