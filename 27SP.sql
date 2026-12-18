DELIMITER $$

CREATE PROCEDURE sp27_student_enrollments(
IN p_id VARCHAR(20)
)
BEGIN
	SELECT
		course.course_id,
        course.title,
        takes.sec_id,
        takes.semester,
        takes.year,
        takes.grade
	FROM student
INNER JOIN takes
	ON student.ID = takes.ID
INNER JOIN course
	ON takes.course_id = course.course_id
WHERE student.ID = p_id
ORDER BY
	takes.year,
	takes.semester,
	course.course_id,
	takes.sec_id;

END $$

DELIMITER ;

CALL sp27_student_enrollments('10000');
CALL sp27_student_enrollments('10554');
		
