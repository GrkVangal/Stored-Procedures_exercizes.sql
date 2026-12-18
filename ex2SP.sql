DELIMITER $$
CREATE PROCEDURE sp_courses_min(IN p_min INT)
BEGIN
 SELECT course_id, title, credits
 FROM course
 WHERE course.credits >= p_min
 ORDER BY title, course_id;
END $$
DELIMITER ;
CALL sp_courses_min(3);
CALL sp_courses_min(4);