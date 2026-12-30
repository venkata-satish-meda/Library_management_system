USE LibraryManagementDB;

-- Older issue records
INSERT INTO Issue_Record
(student_id, book_id, librarian_id, quantity, issue_date, due_date)
VALUES
(1, 1, 1, 1, '2026-09-01', '2026-09-15'),
(2, 5, 2, 1, '2026-09-03', '2026-09-17'),
(3, 1, 1, 1, '2026-09-10', '2026-09-24'),
(4, 3, 3, 1, '2026-10-01', '2026-10-15'),
(1, 5, 2, 1, '2026-10-05', '2026-10-19'),
(5, 7, 1, 2, '2026-10-12', '2026-10-26'),
(6, 1, 3, 1, '2026-11-02', '2026-11-16');

-- Return records
UPDATE Issue_Record
SET return_date = '2026-09-14'
WHERE issue_id = 1;

UPDATE Issue_Record
SET return_date = '2026-09-22'
WHERE issue_id = 2;

UPDATE Issue_Record
SET return_date = '2026-09-24'
WHERE issue_id = 3;

UPDATE Issue_Record
SET return_date = '2026-10-25'
WHERE issue_id = 4;

UPDATE Issue_Record
SET return_date = '2026-10-18'
WHERE issue_id = 5;

UPDATE Issue_Record
SET return_date = '2026-10-30'
WHERE issue_id = 6;

UPDATE Issue_Record
SET return_date = '2026-11-28'
WHERE issue_id = 7;

-- Fine payments
UPDATE Fine
SET payment_status = 'PAID',
    paid_on = '2026-09-22 11:00:00'
WHERE issue_id = 2;

UPDATE Fine
SET payment_status = 'PAID',
    paid_on = '2026-10-30 15:30:00'
WHERE issue_id = 6;

-- Currently issued books
INSERT INTO Issue_Record
(student_id, book_id, librarian_id, quantity, issue_date, due_date)
VALUES
(2, 1, 1, 1, CURDATE() - INTERVAL 30 DAY,
 CURDATE() - INTERVAL 16 DAY),

(3, 8, 2, 1, CURDATE() - INTERVAL 24 DAY,
 CURDATE() - INTERVAL 10 DAY),

(7, 2, 3, 1, CURDATE() - INTERVAL 20 DAY,
 CURDATE() - INTERVAL 6 DAY),

(1, 4, 1, 1, CURDATE() - INTERVAL 5 DAY,
 CURDATE() + INTERVAL 9 DAY),

(4, 6, 2, 1, CURDATE() - INTERVAL 3 DAY,
 CURDATE() + INTERVAL 11 DAY);

-- Verify issue and fine records
SELECT * FROM Issue_Record;
SELECT * FROM Fine;