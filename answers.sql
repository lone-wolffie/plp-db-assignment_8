-- Question 1:

-- Library Management Database
-- Drop database if it's there
DROP DATABASE IF EXISTS library_db;
-- Create database
CREATE DATABASE library_db;
USE library_db;

-- Members Table
-- One-to-Many relationship (member,books)
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE,
    phone VARCHAR(50),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB; -- Enable foreign key constraints, Supports transactions

-- Authors Table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    country VARCHAR(100),
    birth_year INT
) ENGINE=InnoDB;

-- Books Table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE, -- International Standard Book Number
    published_year INT,
    copies_available INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Book_Authors
-- Many-to-Many relationship COMMENT (books,authors)
CREATE TABLE book_authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE (book_id, author_id)
) ENGINE=InnoDB;

-- Loans Table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    status ENUM('borrowed','returned','overdue') NOT NULL DEFAULT 'borrowed',
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insert Members
INSERT INTO members (name, email, phone, address)
VALUES
('Jane Doe','jane@example.com','+254700111222','Nairobi, Kenya'),
('John Doe','john@example.com','+254700333444','Kisumu, Kenya');

-- Insert Authors
INSERT INTO authors (name, country, birth_year)
VALUES
('Chinua Achebe','Nigeria',1930),
('Ngugi wa Thiong\'o','Kenya',1938),
('J.K. Rowling','United Kingdom',1965);

-- Insert Books
INSERT INTO books (title, isbn, published_year, copies_available)
VALUES
('Things Fall Apart','9780435905255',1958,5),
('The River Between','9780435909871',1965,3),
('Harry Potter and the Sorcerer\'s Stone','9780747532699',1997,10);

-- Map Books to Authors
INSERT INTO book_authors (book_id, author_id)
VALUES
(1,1), -- Things Fall Apart, Chinua Achebe
(2,2), -- The River Between, Ngugi wa Thiong'o
(3,3); -- Harry Potter, J.K. Rowling

-- Insert Loans
INSERT INTO loans (member_id, book_id, due_date, status)
VALUES
(1, 1, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY), 'borrowed'),
(2, 3, DATE_ADD(CURRENT_DATE, INTERVAL 7 DAY), 'borrowed');


-- Indexes
CREATE INDEX idx_books_isbn ON books (isbn);
CREATE INDEX idx_loans_member_id ON loans (member_id);
CREATE INDEX idx_loans_book_id ON loans (book_id);
