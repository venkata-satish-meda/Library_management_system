USE LibraryManagementDB;

-- 1. Register a new student
INSERT INTO Student
(student_name, email, phone, city)
VALUES
('Nikhil Joshi', 'nikhil@example.com',
 '9100000009', 'Nagpur');

-- 2. Update student information
UPDATE Student
SET city = 'Secunderabad'
WHERE student_id = 1;

-- 3. Add a new book
INSERT INTO Book
(title, book_code, author_id, category_id,
 publication_year, price, total_copies, available_copies)
VALUES
('Let Us Learn SQL', 'LIB-011', 6, 2,
 2024, 420.00, 3, 3);

-- 4. Update book information
UPDATE Book
SET total_copies = total_copies + 2,
    available_copies = available_copies + 2
WHERE book_id = 10;

-- 5. Issue a book
INSERT INTO Issue_Record
(student_id, book_id, librarian_id,
 quantity, issue_date, due_date)
VALUES
(5, 9, 3, 1, CURDATE(),
 CURDATE() + INTERVAL 14 DAY);

-- 6. Return a book
UPDATE Issue_Record
SET return_date = CURDATE()
WHERE issue_id = 13;

-- 7. Delete an unused category
DELETE FROM Category
WHERE category_id = 6;

-- SELECT queries

-- Display all books
SELECT book_id, title, price, available_copies
FROM Book;

-- Available books
SELECT title, available_copies
FROM Book
WHERE available_copies > 0;

-- Books by category
SELECT title, category_id
FROM Book
WHERE category_id IN (1, 2);

-- Search by title
SELECT title, publication_year
FROM Book
WHERE title LIKE '%Programming%';

-- Students from two cities
SELECT student_name, city
FROM Student
WHERE city = 'Hyderabad'
   OR city = 'Secunderabad';

-- Price range
SELECT title, price
FROM Book
WHERE price BETWEEN 300 AND 600;

-- Overdue books
SELECT issue_id, student_id, book_id, due_date
FROM Issue_Record
WHERE return_date IS NULL
  AND due_date < CURDATE();

-- Sort by publication year
SELECT title, publication_year
FROM Book
ORDER BY publication_year DESC;

-- Count books
SELECT COUNT(*) AS total_titles,
       SUM(total_copies) AS total_copies
FROM Book;

-- Price statistics
SELECT MIN(price) AS lowest,
       MAX(price) AS highest,
       ROUND(AVG(price), 2) AS average
FROM Book;

-- Average fine amount
SELECT ROUND(AVG(fine_amount), 2) AS average_fine
FROM Fine;

-- Categories with more than two books
SELECT category_id, COUNT(*) AS book_count
FROM Book
GROUP BY category_id
HAVING COUNT(*) > 2;