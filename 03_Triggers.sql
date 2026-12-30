USE LibraryManagementDB;

-- Trigger 1: Check before issuing a book
DELIMITER //

CREATE TRIGGER trg_check_before_issue
BEFORE INSERT ON Issue_Record
FOR EACH ROW
BEGIN
    DECLARE v_available INT;

    SELECT available_copies INTO v_available
    FROM Book
    WHERE book_id = NEW.book_id
    FOR UPDATE;

    IF NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    IF NEW.quantity > v_available THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Not enough copies available';
    END IF;

    IF NEW.return_date IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A new issue cannot have a return date';
    END IF;
END //

DELIMITER ;

-- Trigger 2: Reduce stock after issuing
DELIMITER //

CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON Issue_Record
FOR EACH ROW
BEGIN
    UPDATE Book
    SET available_copies = available_copies - NEW.quantity
    WHERE book_id = NEW.book_id;
END //

DELIMITER ;

-- Trigger 3: Process book return and fine
DELIMITER //

CREATE TRIGGER trg_process_return
AFTER UPDATE ON Issue_Record
FOR EACH ROW
BEGIN
    IF OLD.return_date IS NULL
       AND NEW.return_date IS NOT NULL THEN

        UPDATE Book
        SET available_copies = available_copies + OLD.quantity
        WHERE book_id = OLD.book_id;

        IF NEW.return_date > NEW.due_date THEN
            INSERT INTO Fine (issue_id, fine_amount)
            VALUES (
                NEW.issue_id,
                DATEDIFF(NEW.return_date, NEW.due_date)
                * 5 * NEW.quantity
            );
        END IF;
    END IF;
END //

DELIMITER ;

-- Trigger 4: Protect issue records
DELIMITER //

CREATE TRIGGER trg_protect_issue
BEFORE UPDATE ON Issue_Record
FOR EACH ROW
BEGIN
    IF OLD.return_date IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This book is already returned';
    END IF;

    IF NEW.book_id <> OLD.book_id
       OR NEW.quantity <> OLD.quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book and quantity of an issue cannot be changed';
    END IF;
END //

DELIMITER ;

-- Verify triggers
SHOW TRIGGERS;