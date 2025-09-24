# Library Management System (SQL Project)

## Overview
This project is a **Library Management System database** designed to demonstrate database design concepts such as:
- **One-to-One**
- **One-to-Many**
- **Many-to-Many** relationships  

It can be used to manage books, authors, members, and loans in a library.

---

## Features
- Manage library **members**
- Store **books** with multiple **authors**
- Track **loans** (borrowing and returning of books)
- Ensure proper relationships and constraints with **foreign keys**
- Covers all types of relationships:
  - **One-to-One**
  - **One-to-Many**
  - **Many-to-Many**

---

## Database Schema & Relationships

### 1. Members
- Stores details of people who borrow books.
- **One-to-Many**: A member can borrow many books via `loans`.

### 2. Books
- Stores details of available books.
- **One-to-Many**: A book can appear in many loans.
- **Many-to-Many**: A book can have multiple authors (via `book_authors`).

### 3. Authors
- Stores author information.
- **Many-to-Many**: An author can write multiple books.

### 4. Book_Authors 
- Implements **Many-to-Many** between `books` and `authors`.

### 5. Loans
- Tracks which member borrowed which book and when.
- **One-to-Many**: A member → many loans.
- **One-to-Many**: A book → many loans.

---

## Relationships Summary
- **One-to-Many**: 
  - `members` → `loans`
  - `books` → `loans`
- **Many-to-Many**: `books` ↔ `authors` (via `book_authors`)

---

## How to Use
1. Open MySQL Workbench or CLI.
2. Run the SQL file:
   ```sql
   SOURCE library_db.sql;
3. Switch to the database:
   ```sql
   USE library_db;
4. Explore tables:
   ```sql
   SHOW TABLES;
5. Insert sample data and test queries:
   ```sql
   SELECT * FROM members;
   SELECT * FROM books;

---

## Contribution
Feel free to fork the repository and submit pull requests for improvements or additional features.

---

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.


