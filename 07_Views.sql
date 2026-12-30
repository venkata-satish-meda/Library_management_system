USE LibraryManagementDB;

-- 1. Available books view
CREATE VIEW Available_Books_View AS
SELECT b.book_id,
       b.title,
       a.author_name,
       c.category_name,
       b.available_copies
FROM Book b
JOIN Author a
ON b.author_id = a.author_id
JOIN Category c
ON b.category_id = c.category_id
WHERE b.available_copies > 0;

-- Display available books
SELECT * FROM Available_Books_View;


-- 2. Student borrowing details view
CREATE VIEW Student_Borrowing_View AS
SELECT i.issue_id,
       s.student_id,
       s.student_name,
       b.title,
       i.quantity,
       i.issue_date,
       i.due_date,
       i.return_date,
       IF(i.return_date IS NULL,
          'ISSUED',
          'RETURNED') AS issue_status
FROM Issue_Record i
JOIN Student s
ON i.student_id = s.student_id
JOIN Book b
ON i.book_id = b.book_id;

-- Display student borrowing details
SELECT * FROM Student_Borrowing_View;


-- 3. Overdue books and fine report view
CREATE VIEW Overdue_Fine_View AS
SELECT i.issue_id,
       s.student_name,
       b.title,
       i.due_date,
       i.return_date,

       DATEDIFF(
           COALESCE(i.return_date, CURDATE()),
           i.due_date
       ) AS late_days,

       COALESCE(
           f.fine_amount,
           DATEDIFF(CURDATE(), i.due_date)
           * 5 * i.quantity
       ) AS fine,

       COALESCE(
           f.payment_status,
           'NOT RETURNED'
       ) AS status

FROM Issue_Record i
JOIN Student s
ON i.student_id = s.student_id
JOIN Book b
ON i.book_id = b.book_id
LEFT JOIN Fine f
ON i.issue_id = f.issue_id

WHERE f.fine_id IS NOT NULL
   OR (i.return_date IS NULL AND i.due_date < CURDATE());

-- Display overdue report
SELECT * FROM Overdue_Fine_View;