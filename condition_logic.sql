DELIMITER //
	CREATE PROCEDURE set_grade (IN marks INT, OUT grade CHAR(5))
    BEGIN
		IF marks >= 80 then
			SET grade = 'A';
		ELSEIF marks >= 60 then
			SET grade = 'B';
		ELSEIF marks >= 40 then
			SET grade = 'C';
		ELSE
			SET grade = 'fail';
		END IF;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE give_bonus (IN service INT, OUT bonus VARCHAR(20))
    BEGIN
		IF service >= 10 then
			set bonus = 'greate bonus';
		ELSEIF service >= 6 then
			set bonus = 'medium bonus';
		ELSE
			set bonus = 'small bonus';
		END IF;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE conditionaly_access(
		INOUT sid INT,
        OUT sname varchar(30),
        OUT sgrade char(2),
        OUT message varchar(30)
	)
    BEGIN
		IF EXISTS(SELECT 1 FROM student where id = sid) THEN
			select id, name, grade into sid, sname, sgrade
            from student where id = sid;
            set message = 'student found';
		ELSE
			SET message = 'student not found';
            set sid = null;
            set sname = null;
            set sgrade = null;
		END IF;
    END //
DELIMITER //

set @id = 14;
call conditionaly_access(@id, @sname, @sgrade, @message);
select @id, @sname, @sgrade, @message;
