DELIMITER $$
CREATE PROCEDURE sp_list_departments()
BEGIN
 SELECT dept_name, building, budget
 FROM department
 ORDER BY dept_name;
END $$
DELIMITER ;
CALL sp_list_departments();