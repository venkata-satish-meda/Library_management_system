USE LibraryManagementDB;

-- 1. IN parameter: Student borrowing history
DELIMITER //

CREATE PROCEDURE GetStudentHistory(
    IN p_student_id INT
)
BEGIN
    SELECT issue_id,
           title,
           issue_date,
           return_date,
           issue_status
    FROM Student_Borrowing_View
    WHERE student_id = p_student_id
    ORDER BY issue_date;
END //

DELIMITER ;

-- Call procedure
CALL GetStudentHistory(1);


-- 2. OUT parameter: Currently issued books
DELIMITER //

CREATE PROCEDURE GetIssuedCount(
    OUT p_total INT
)
BEGIN
    SELECT COALESCE(SUM(quantity), 0)
    INTO p_total
    FROM Issue_Record
    WHERE return_date IS NULL;
END //

DELIMITER ;

-- Call procedure
CALL GetIssuedCount(@issued);

SELECT @issued AS books_currently_issued;


-- 3. INOUT parameter: Fine concession
DELIMITER //

CREATE PROCEDURE ApplyFineConcession(
    INOUT p_amount DECIMAL(8,2),
    IN p_percent INT
)
BEGIN
    SET p_amount =
        p_amount - (p_amount * p_percent / 100);
END //

DELIMITER ;

-- Test concession
SET @fine = 100.00;

CALL ApplyFineConcession(@fine, 20);

SELECT @fine AS fine_after_concession;