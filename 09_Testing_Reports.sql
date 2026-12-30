USE LibraryManagementDB;

-- 1. Check initial stock
SELECT title, available_copies
FROM Book
WHERE book_id = 7;

-- 2. Issue two copies of Mathematics Class XII
INSERT INTO Issue_Record
(student_id, book_id, librarian_id,
 quantity, issue_date, due_date)
VALUES
(6, 7, 2, 2,
 CURDATE() - INTERVAL 18 DAY,
 CURDATE() - INTERVAL 4 DAY);

SET @new_issue = LAST_INSERT_ID();

-- 3. Verify issue and reduced stock
SELECT *
FROM Issue_Record
WHERE issue_id = @new_issue;

SELECT title, available_copies
FROM Book
WHERE book_id = 7;

-- 4. Return the book
UPDATE Issue_Record
SET return_date = CURDATE()
WHERE issue_id = @new_issue;

-- 5. Verify restored stock and fine
SELECT title, available_copies
FROM Book
WHERE book_id = 7;

SELECT *
FROM Fine
WHERE issue_id = @new_issue;

-- 6. Update fine payment status
UPDATE Fine
SET payment_status = 'PAID',
    paid_on = NOW()
WHERE issue_id = @new_issue;

SELECT *
FROM Fine
WHERE issue_id = @new_issue;


-- REPORT 1: Most borrowed books
SELECT b.title,
       SUM(i.quantity) AS times_borrowed
FROM Book b
JOIN Issue_Record i
ON b.book_id = i.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC, b.title
LIMIT 5;


-- REPORT 2: Students with highest borrowing counts
SELECT s.student_name,
       SUM(i.quantity) AS books_borrowed
FROM Student s
JOIN Issue_Record i
ON s.student_id = i.student_id
GROUP BY s.student_id, s.student_name
ORDER BY books_borrowed DESC, s.student_name
LIMIT 5;


-- REPORT 3: Available copies by category
SELECT c.category_name,
       SUM(b.available_copies) AS available
FROM Category c
JOIN Book b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY available DESC;


-- REPORT 4: Overdue books
SELECT issue_id,
       student_name,
       title,
       late_days,
       fine AS estimated_fine
FROM Overdue_Fine_View
WHERE return_date IS NULL
ORDER BY late_days DESC;


-- REPORT 5: Total fines collected
SELECT COALESCE(SUM(fine_amount), 0)
AS total_collected
FROM Fine
WHERE payment_status = 'PAID';


-- REPORT 6: Pending fine payments
SELECT s.student_name,
       f.issue_id,
       f.fine_amount
FROM Fine f
JOIN Issue_Record i
ON f.issue_id = i.issue_id
JOIN Student s
ON i.student_id = s.student_id
WHERE f.payment_status = 'PENDING'
ORDER BY f.fine_amount DESC;


-- REPORT 7: Books never borrowed
SELECT b.title, b.total_copies
FROM Book b
WHERE NOT EXISTS (
    SELECT 1
    FROM Issue_Record i
    WHERE i.book_id = b.book_id
);


-- REPORT 8: Librarian-wise issue statistics
SELECT l.librarian_name,
       COUNT(i.issue_id) AS issues_handled,
       COALESCE(SUM(i.quantity), 0) AS copies_issued
FROM Librarian l
LEFT JOIN Issue_Record i
ON l.librarian_id = i.librarian_id
GROUP BY l.librarian_id, l.librarian_name
ORDER BY issues_handled DESC;