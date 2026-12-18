DELIMITER $$
CREATE PROCEDURE sp_building_students(
 IN p_building VARCHAR(100))
BEGIN
 SELECT department.dept_name, department.building,
 COUNT(student.ID) AS student_count
 FROM department
 LEFT JOIN student
 ON department.dept_name = student.dept_name
 WHERE department.building = p_building
 GROUP BY department.dept_name, department.building
 ORDER BY department.dept_name;
END $$
DELIMITER ;
SELECT DISTINCT building FROM department;
CALL sp_building_students('Turing');