USE LibraryManagementDB;

-- Categories
INSERT INTO Category (category_name) VALUES
('Programming'),
('Database'),
('Fiction'),
('Mathematics'),
('Self Help'),
('Travel');

-- Authors
INSERT INTO Author (author_name, city) VALUES
('Reema Thareja', 'Delhi'),
('E. Balagurusamy', 'Coimbatore'),
('R. K. Narayan', 'Mysuru'),
('R. D. Sharma', 'Delhi'),
('A. P. J. Abdul Kalam', 'Rameswaram'),
('Vikram Vaswani', 'Mumbai');

-- Students
INSERT INTO Student
(student_name, email, phone, city) VALUES
('Sai Teja', 'saiteja@example.com', '9100000001', 'Hyderabad'),
('Priya Nair', 'priya@example.com', '9100000002', 'Kochi'),
('Arjun Verma', 'arjun@example.com', '9100000003', 'Warangal'),
('Sneha Patil', 'sneha@example.com', '9100000004', 'Pune'),
('Imran Ali', 'imran@example.com', '9100000005', 'Hyderabad'),
('Kavya Iyer', 'kavya@example.com', '9100000006', 'Chennai'),
('Rohit Das', 'rohit@example.com', '9100000007', 'Kolkata'),
('Divya Goud', 'divya@example.com', '9100000008', 'Nizamabad');

-- Librarians
INSERT INTO Librarian
(librarian_name, email, phone) VALUES
('Lakshmi Devi', 'lakshmi@library.example', '9200000001'),
('Suresh Babu', 'suresh@library.example', '9200000002'),
('Farheen Begum', 'farheen@library.example', '9200000003');

-- Books
INSERT INTO Book
(title, book_code, author_id, category_id,
 publication_year, price, total_copies, available_copies)
VALUES
('Python Programming', 'LIB-001', 1, 1, 2023, 550.00, 5, 5),
('Programming in ANSI C', 'LIB-002', 2, 1, 2019, 480.00, 4, 4),
('Data Structures Using C', 'LIB-003', 1, 2, 2018, 620.00, 3, 3),
('MySQL Basics', 'LIB-004', 6, 2, 2017, 700.00, 2, 2),
('Malgudi Days', 'LIB-005', 3, 3, 1943, 250.00, 4, 4),
('The Guide', 'LIB-006', 3, 3, 1958, 299.00, 3, 3),
('Mathematics Class XII', 'LIB-007', 4, 4, 2021, 750.00, 6, 6),
('Wings of Fire', 'LIB-008', 5, 5, 1999, 350.00, 1, 1),
('Ignited Minds', 'LIB-009', 5, 5, 2002, 225.00, 3, 3),
('Java Programming', 'LIB-010', 2, 1, 2022, 590.00, 2, 2);

-- Verify inserted data
SELECT * FROM Category;
SELECT * FROM Author;
SELECT * FROM Student;
SELECT * FROM Librarian;
SELECT * FROM Book;