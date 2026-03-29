CREATE TABLE audit_logs(
	id int auto_increment primary key,
    action_type varchar(20),
    tableName varchar(20),
    record_id int,
    action_by varchar(50),
    action_time datetime
);

DELIMITER //
CREATE TRIGGER log_delete_user
BEFORE DELETE 
ON users
FOR EACH ROW
BEGIN
	INSERT INTO audit_logs(action_type, tableName, record_id, action_by, action_time)
    values ('DELETE', 'users', OLD.id, CURRENT_USER(), NOW());
END //
DELIMITER ;

select * from users;
insert into users (id,name, age) values
(3, 'wazir', 14);

delete from users where id = 3;
select * from audit_logs;