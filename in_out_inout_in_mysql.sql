DELIMITER //
	CREATE PROCEDURE get_student_byID (IN sid INT)
	BEGIN
		select * from student where id = sid;
	END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE get_student (IN sid INT)
    BEGIN
		select * from student where id > sid;
	END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE odd_id_student()
    BEGIN 
		SELECT * FROM student WHERE id%2 != 0;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE get_student_by_nameORid(
		IN sid INT,
        IN sname varchar(30)
    )
    BEGIN
		SELECT * FROM student WHERE id = sid and name = sname;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE get_grade(
		IN sid INT,
        OUT sname varchar(30),
        OUT sgrade varchar(20)
    )
    BEGIN
    SELECT name, concat('Grade is',grade) INTO sname, sgrade
    from student where id = sid;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE counter(INOUT num INT)
    BEGIN
		set num = num + 10;
    END//
DELIMITER //

set @n = 25;
call counter(@n);
select @n;