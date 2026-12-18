DELIMITER $$

CREATE PROCEDURE sp18_student_stats(
    IN p_dept VARCHAR(100),
    OUT p_count BIGINT,
    OUT p_avg DECIMAL(14,2)
)
BEGIN
    SELECT COUNT(*), AVG(tot_cred)
    INTO p_count, p_avg
    FROM student
    WHERE dept_name = p_dept;
END $$

DELIMITER ;