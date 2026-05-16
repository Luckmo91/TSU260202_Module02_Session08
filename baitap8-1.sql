CREATE DATABASE ss8;
CREATE TABLE students (
student_id INT PRIMARY KEY ,
student_name VARCHAR(255) NOT NULL ,
student_class VARCHAR(10) NOT NULL
);

INSERT INTO students (student_id, student_name, student_class) 
VALUES (1, 'Nguyen Van A', 'IT01');

DELIMITER //
CREATE PROCEDURE sp_get_all_students()
BEGIN 
SELECT *FROM students ;
END //
DELIMITER ;

CALL sp_get_all_students();