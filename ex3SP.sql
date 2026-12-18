DELIMITER $$
CREATE PROCEDURE sp_count_courses(
 IN p_dept VARCHAR(100), OUT p_count BIGINT)
BEGIN
 SELECT COUNT(*) INTO p_count
 FROM course
 WHERE course.dept_name = p_dept;
END $$
DELIMITER ;
SELECT dept_name FROM department;
CALL sp_count_courses('Physics', @n);
SELECT @n AS course_count;