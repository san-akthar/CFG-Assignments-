CREATE DATABASE library_db;
USE library_db;

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    available_copies INT NOT NULL CHECK (available_copies >= 0)
);

CREATE TABLE Borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Members (first_name, last_name, email) VALUES
('Sania', 'Akthar', 'sania@email.com'),
('Zelo', 'Akthar', 'zelo@email.com'),
('Radiah', 'Begum', 'radiah@email.com'),
('Tasmin', 'Aktar', 'tasmin@email.com'),
('Samiyah', 'Munim', 'samiyah@email.com'),
('Faiza', 'Choudhury', 'faiza@email.com'),
('Humayrah', 'Begum', 'humayrah@email.com'),
('Anysha', 'Aktar', 'anysha@email.com');

INSERT INTO Books (title, author, genre, available_copies) VALUES
('The Hunger Games', 'Suzanne Collins', 'Dystopian', 5),
('Babel', 'R.F. Kuang', 'Fiction', 3),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 4),
('The Sword of Kaigen', 'M.L. Wang', 'Fantasy', 6),
('The Secret Garden', 'Frances Hodgson Burnett', 'Classic', 2),
('Moby Dick', 'Herman Melville', 'Adventure', 1),
('Pride and Prejudice', 'Jane Austen', 'Romance', 4),
('The Catcher in the Rye', 'J.D. Salinger', 'Fiction', 3);

INSERT INTO Borrowings (member_id, book_id, borrow_date, return_date) VALUES
(1, 2, '2026-01-10', '2026-01-20'),
(2, 1, '2026-02-01', NULL),
(3, 3, '2026-02-05', '2026-02-15'),
(4, 4, '2026-03-01', NULL),
(5, 5, '2026-03-03', NULL),
(6, 6, '2026-03-10', '2026-03-18'),
(7, 7, '2026-03-12', NULL),
(8, 8, '2026-03-15', NULL);

-- Testing 

SELECT * FROM Members; 

SELECT * FROM Books;

SELECT * FROM Borrowings;

-- Running: check member joining date

SELECT * FROM Members
ORDER BY join_date DESC;

-- Running: check books with highest stock

SELECT * FROM Books
ORDER BY available_copies DESC;

-- Running: check who borrow which book 

SELECT m.first_name, m.last_name, b.title
FROM Borrowings br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id;

-- Running: Check what books have not been returned yet

SELECT * FROM Borrowings
WHERE return_date IS NULL;

-- Running: Check Fantasy Books

SELECT * FROM Books
WHERE genre = 'Fantasy';

-- Aggregate Functions 
-- Running: Count all Books 

SELECT COUNT(*) AS total_books
FROM Books;

-- Check Average Copies Availble 

SELECT AVG(available_copies) AS average_copies
FROM Books;

-- Built in Functions 
-- Running: Names in uppercase 

SELECT UPPER(first_name), UPPER(last_name)
FROM Members;

-- Check how many days books have been borrowed 

SELECT borrowing_id, DATEDIFF(CURDATE(), borrow_date) AS days_borrowed
FROM Borrowings;

-- Update Query
-- Running: if someone borrows a book

UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 1;

SELECT * FROM Books
WHERE book_id = 1;

-- Checking if I Delete Query 

-- DELETE FROM Borrowings
-- WHERE borrowing_id = 1;

SELECT * FROM Borrowings;

-- All works :) yippee 

-- Stored Procedure 

DELIMITER //

CREATE PROCEDURE GetBorrowedBooksByMember(IN memberId INT)
BEGIN
    SELECT b.title, br.borrow_date
    FROM Borrowings br
    JOIN Books b ON br.book_id = b.book_id
    WHERE br.member_id = memberId;
END //

DELIMITER ;

CALL GetBorrowedBooksByMember(2);

-- If above does not work, the below stored procedure also gives the same result

SELECT b.title, br.borrow_date
FROM Borrowings br
JOIN Books b ON br.book_id = b.book_id
WHERE br.member_id = 2;

DROP DATABASE library_db;










