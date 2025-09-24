-- Create Database
CREATE DATABASE library_db;
USE library_db;

-- Members Table
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20)
);

-- Books Table
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL
);

-- Borrow Table (Many-to-Many: Members borrow Books)
CREATE TABLE Borrow (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
        ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
        ON DELETE CASCADE
);


-- Insert sample Members
INSERT INTO Members (name, email, phone)
VALUES
('Alice Johnson', 'alice@example.com', '0712345678'),
('Brian Otieno', 'brian@example.com', '0723456789'),
('Cynthia Mwangi', 'cynthia@example.com', '0734567890');

-- Insert sample Books
INSERT INTO Books (title, author, isbn)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565'),
('Things Fall Apart', 'Chinua Achebe', '9780385474542'),
('Introduction to SQL', 'John Doe', '9781234567897');

-- Insert sample Borrow records
INSERT INTO Borrow (member_id, book_id, borrow_date, return_date)
VALUES
(1, 1, '2025-09-01', '2025-09-15'),
(2, 2, '2025-09-05', NULL),
(3, 3, '2025-09-07', '2025-09-21');