DELIMITER $$

CREATE PROCEDURE sp26_courses_building(
IN p_building VARCHAR(100), IN p_min INT
)
BEGIN
	SELECT
		course.course_id,
        course.title,
        course.dept_name,
        course.credits,
        department.building
	FROM course
    JOIN department
		ON course.dept_name = department.dept_name
	WHERE department.building = p_building
      AND course.credits >= p_min;
    
END $$

DELIMITER ;

CALL sp26_courses_building('Turing', 4);
CALL sp26_courses_building('Tesla', 4);
