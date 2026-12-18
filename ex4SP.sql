DELIMITER $$
CREATE PROCEDURE sp_add_courses(INOUT p_total BIGINT)
BEGIN
 DECLARE v_count BIGINT;
 SELECT COUNT(*) INTO v_count FROM course;
 SET p_total = p_total + v_count;
END $$
DELIMITER ;
SET @n = 10;
CALL sp_add_courses(@n);
SELECT @n AS total_courses;
CALL sp_add_courses(@n);
SELECT @n AS total_courses;
