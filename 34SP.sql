DELIMITER $$
CREATE PROCEDURE
sp34_unselected(IN p_year INT)

BEGIN
		select 
			course.course_id,
            title,
            COUNT(*) as enrollment_count
		from course left join takes on
        course.course_id = takes.course_id
        and takes.year = p_year
        group by course.course_id,title
        having count(takes.ID) = 0;
        
END
$$ DELIMITER ;

call sp34_unselected(2010);