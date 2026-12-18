DELIMITER $$

CREATE PROCEDURE sp25_students_building(
    IN p_building VARCHAR(100)
)
BEGIN

    SELECT
        student.ID,
        student.name,
        department.dept_name,
        department.building
    FROM student
    INNER JOIN department
        ON student.dept_name = department.dept_name
    WHERE department.building = p_building;

END $$

DELIMITER ;

