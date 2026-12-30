USE LibraryManagementDB;

-- 1. INNER JOIN: Book and Author
SELECT b.title, a.author_name
FROM Book b
INNER JOIN Author a
ON b.author_id = a.author_id;

-- 2. INNER JOIN: Book and Category
SELECT b.title, c.category_name
FROM Book b
INNER JOIN Category c
ON b.category_id = c.category_id;

-- 3. Student and issue records
SELECT s.student_name,
       i.issue_id,
       i.issue_date,
       i.return_date
FROM Student s
INNER JOIN Issue_Record i
ON s.student_id = i.student_id
ORDER BY s.student_name, i.issue_date;

-- 4. Complete issue details
SELECT i.issue_id,
       s.student_name,
       b.title,
       l.librarian_name,
       i.due_date
FROM Issue_Record i
JOIN Student s
ON i.student_id = s.student_id
JOIN Book b
ON i.book_id = b.book_id
JOIN Librarian l
ON i.librarian_id = l.librarian_id
ORDER BY i.issue_id;

-- 5. Students who never borrowed
SELECT s.student_id, s.student_name
FROM Student s
LEFT JOIN Issue_Record i
ON s.student_id = i.student_id
WHERE i.issue_id IS NULL;

-- 6. Books never issued
SELECT b.book_id, b.title
FROM Book b
LEFT JOIN Issue_Record i
ON b.book_id = i.book_id
WHERE i.issue_id IS NULL;

-- 7. Return and fine details
SELECT i.issue_id,
       s.student_name,
       i.due_date,
       i.return_date,
       COALESCE(f.fine_amount, 0) AS fine,
       COALESCE(f.payment_status, 'NO FINE') AS status
FROM Issue_Record i
JOIN Student s
ON i.student_id = s.student_id
LEFT JOIN Fine f
ON i.issue_id = f.issue_id
WHERE i.return_date IS NOT NULL
ORDER BY i.issue_id;

-- 8. Total books borrowed by each student
SELECT s.student_name,
       COALESCE(SUM(i.quantity), 0) AS books_borrowed
FROM Student s
LEFT JOIN Issue_Record i
ON s.student_id = i.student_id
GROUP BY s.student_id, s.student_name
ORDER BY books_borrowed DESC;