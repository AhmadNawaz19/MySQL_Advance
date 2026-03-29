select * from invoice;
truncate table invoice;
DELIMITER //
	CREATE PROCEDURE generate_invoice( OUT message VARCHAR(40))
		BEGIN
			DECLARE inv INT DEFAULT 1001;
            invoice_loop: WHILE inv <= 1005 DO
				IF EXISTS ( SELECT inv FROM invoice WHERE invoice.inv = inv) then
					SET message = 'there is duplicate data';
					select @message;
                    LEAVE invoice_loop;
				ELSE
					INSERT INTO invoice (inv, status) values
                    (inv, 'pending');
                    SET message = 'the data insert';
				END IF;
                SET inv = inv + 1;
			END WHILE;
        END//
DELIMITER //

DELIMITER //
	CREATE PROCEDURE loop_demo()
    BEGIN
		DECLARE i INT DEFAULT 1;
        test_loop : LOOP
			SELECT i;
			SET i = i+1;
			IF i > 5 THEN
				LEAVE test_loop;
			END IF;
        END LOOP;
    END //
DELIMITER //

DELIMITER //
	CREATE PROCEDURE porccess_order_loop()
    BEGIN 
		DECLARE remaining INT;
        SELECT count(*) INTO remaining
        FROM invoice where status = 'pending';
        order_loop : LOOP
			IF remaining = 0 then
				LEAVE order_loop;
			END IF;
            UPDATE invoice SET status = 'processed'
            WHERE status = 'pending' limit 1;
            SET remaining = remaining - 1;
		END LOOP;
    END //
DELIMITER //

SELECT * FROM invoice;
call porccess_order_loop();
