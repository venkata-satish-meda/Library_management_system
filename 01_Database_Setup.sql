CREATE DATABASE IF NOT EXISTS LibraryManagementDB;
USE LibraryManagementDB;

-- 1. Category
CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 2. Author
CREATE TABLE Author (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL,
    city VARCHAR(60)
) ENGINE=InnoDB;

-- 3. Student
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    city VARCHAR(60),
    registered_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 4. Librarian
CREATE TABLE Librarian (
    librarian_id INT PRIMARY KEY AUTO_INCREMENT,
    librarian_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(15)
) ENGINE=InnoDB;

-- 5. Book
CREATE TABLE Book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    book_code VARCHAR(20) NOT NULL UNIQUE,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    publication_year INT,
    price DECIMAL(8,2) NOT NULL,
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,

    FOREIGN KEY (author_id) REFERENCES Author(author_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id),

    CHECK (price >= 0),
    CHECK (total_copies >= 0),
    CHECK (available_copies >= 0
           AND available_copies <= total_copies)
) ENGINE=InnoDB;

-- 6. Issue_Record
CREATE TABLE Issue_Record (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    book_id INT NOT NULL,
    librarian_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (librarian_id) REFERENCES Librarian(librarian_id),

    CHECK (quantity > 0),
    CHECK (due_date >= issue_date),
    CHECK (return_date IS NULL OR return_date >= issue_date)
) ENGINE=InnoDB;

-- 7. Fine
CREATE TABLE Fine (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT NOT NULL UNIQUE,
    fine_amount DECIMAL(8,2) NOT NULL,
    payment_status VARCHAR(10) NOT NULL DEFAULT 'PENDING',
    paid_on DATETIME DEFAULT NULL,

    FOREIGN KEY (issue_id) REFERENCES Issue_Record(issue_id),

    CHECK (fine_amount > 0),
    CHECK (payment_status IN ('PENDING', 'PAID'))
);

-- Verify tables
SHOW TABLES;