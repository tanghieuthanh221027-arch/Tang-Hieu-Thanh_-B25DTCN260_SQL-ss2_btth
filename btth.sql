CREATE DATABASE borrow_book_management;
USE borrow_book_management;

CREATE TABLE books(
	bookId CHAR(5) PRIMARY KEY,
    bookName VARCHAR(200) NOT NULL,
    quantity INT CHECK(quantity >= 0),
    lentFee DEC(10,2) DEFAULT 5000
);

SELECT * FROM books;

CREATE TABLE borrow_books(
	borrowId INT PRIMARY KEY AUTO_INCREMENT,
    bookId CHAR(5) NOT NULL,
    FOREIGN KEY (bookId) REFERENCES books(bookId),
    borrowDate DATE DEFAULT(current_timestamp())
);

SELECT * FROM borrow_books;

ALTER TABLE books
ADD bookDate DATE 