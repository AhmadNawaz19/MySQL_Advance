CREATE TABLE users(
	id INT primary key,
    name varchar(20) not null,
    age INT check( age > 10),
    create_at Date
);

DELIMITER //
CREATE TRIGGER set_date
BEFORE INSERT
ON users
FOR EACH ROW
BEGIN 
	SET NEW.create_at = NOW();
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER before_delete
BEFORE DELETE
ON users
FOR EACH ROW
BEGIN 
	SIGNAL SQLSTATE '45000' SET message_text = 'cannot delete user!';
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER before_update
BEFORE UPDATE
ON users
FOR EACH ROW
BEGIN
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'NOT UPDATED ALLOW..';
END //
DELIMITER ;

insert into users(id, name, age) values
(1, 'abc', 23);
select * from users;
delete from users where id = 1;
UPDATE users set name = 'ahmad nawaz' where id = 1;

DELIMITER //
CREATE TRIGGER check_stock_in_inventory
BEFORE INSERT
ON orders
FOR EACH ROW
BEGIN
	DECLARE check_quantity INT DEFAULT 0;
    SELECT stock into check_quantity from inventory where NEW.product_id = product_id;
    if check_quantity < NEW.quantity then
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'insufficient stack';
	end if;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER reduce_stack
AFTER INSERT
ON orders
FOR EACH ROW
BEGIN
	UPDATE inventory
    SET stock = stock - NEW.quantity where product_id = NEW.product_id;
END //
DELIMITER ;

