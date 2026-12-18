DELIMITER $$

CREATE PROCEDURE sp20_credit_gap(
    IN p_id VARCHAR(20),
    IN p_target INT,
    OUT p_gap INT
)
BEGIN
    DECLARE v_credits INT;

    SELECT MAX(tot_cred)
    INTO v_credits
    FROM student
    WHERE ID = p_id;

    IF v_credits IS NULL THEN
        SET p_gap = NULL;
    ELSE
        SET p_gap = GREATEST(p_target - v_credits, 0);
    END IF;

END $$

DELIMITER ;