Library Management Database (MySQL)

This project is a Library Management Database created for learning database design and implementation in MySQL. It demonstrates how to design a relational database with multiple tables, proper constraints, and relationships.

📚 Project Overview

The database manages information about library members, books, and borrow transactions.
It shows how One-to-Many and Many-to-Many relationships work using foreign keys and a junction table.

🗂️ Database Structure
1. Members Table

Stores information about library members.

member_id (Primary Key, Auto Increment)

name (Not Null)

email (Unique, Not Null)

phone

2. Books Table

Stores details of books available in the library.

book_id (Primary Key, Auto Increment)

title (Not Null)

author (Not Null)

isbn (Unique, Not Null)

3. Borrow Table

Tracks which member borrowed which book and when.
Acts as a junction table to implement a Many-to-Many relationship between Members and Books.

borrow_id (Primary Key, Auto Increment)

member_id (Foreign Key → Members)

book_id (Foreign Key → Books)

borrow_date (Not Null)

return_date (Nullable)

⚙️ Features

Primary Keys to uniquely identify each record.

Foreign Keys to maintain referential integrity between tables.

Many-to-Many relationship implemented via the Borrow table.

Sample data inserted for quick testing.

🛠️ How to Use
1️⃣ Requirements

MySQL installed on your system

MySQL Workbench or command line client

2️⃣ Installation Steps

Download or clone this repository.

Open the file library_db.sql.

Run the script in MySQL Workbench or MySQL CLI:

mysql -u your_username -p < library_db.sql


Switch to the database:

USE library_db;


Test the data:

SELECT * FROM Members;
SELECT * FROM Books;
SELECT * FROM Borrow;



One Member can borrow many Books.

One Book can be borrowed by many Members.

📝 Sample Queries
-- List all borrowed books with member names
SELECT Members.name, Books.title, Borrow.borrow_date, Borrow.return_date
FROM Borrow
JOIN Members ON Borrow.member_id = Members.member_id
JOIN Books ON Borrow.book_id = Books.book_id;

📧 Author

Created by Teddy Biketi for a database management assignment.