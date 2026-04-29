CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book(
	BookID INT PRIMARY KEY AUTO_INCREMENT,
    BookName VARCHAR(100) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Year_Publish YEAR ,
    Quantity INT
);

CREATE TABLE Reader(
	ReaderID INT PRIMARY KEY AUTO_INCREMENT,
    ReaderName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15) ,
    Date_of_birth DATE
);

CREATE TABLE Borrow_Card(
	BorrowID VARCHAR(5) PRIMARY KEY,
    BookID INT,
    ReaderID INT,
    Borrowing_date DATE,
    Return_date DATE,
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (ReaderID) REFERENCES Reader(ReaderID)
);

CREATE TABLE Borrow_Detail(
	Borrow_Detail_Id INT PRIMARY KEY AUTO_INCREMENT,
	BorrowID VARCHAR(5),
    BookID INT,
	borrowed_state BOOLEAN,
    borrowing_fee DECIMAL(12, 0),
    FOREIGN KEY (BorrowID) REFERENCES Borrow_Card(BorrowID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);

-- phần 2
ALTER TABLE Reader
ADD Address TEXT;

ALTER TABLE Book
RENAME COLUMN Year_Publish TO Year_Of_Release;

DROP TABLE Borrow_Detail;
DROP TABLE Borrow_Card;
-- DROP TABLE Book;
-- DROP TABLE Reader;

-- phần 3
INSERT INTO Book (BookName, Author, Year_Of_Release, Quantity)
VALUES
('Lập trình SQL căn bản', 'Nguyễn Văn A', 2018, 25),
('Dreams of Tomorrow', 'Emily Carter', 2021, 40),
('Hidden Truths', 'Nguyễn Nhật Ánh', 2015, 18),
('Journey Beyond Stars', 'Sophia Lee', 2023, 30),
('Echoes of the Past', 'Jack London', 2019, 22);

INSERT INTO Reader (ReaderName, Email, Phone, Date_of_birth)
VALUES
('Nguyễn Văn An', 'an.nguyen01@gmail.com', '0987654321', '1998-05-12'),
('Trần Thị Bích', NULL, '0912345678', '2000-11-23'),
('Lê Minh Tuấn', 'tuan.le03@gmail.com', '0977123456', '1995-07-30'),
('Phạm Hoàng Nam', 'nam.pham04@gmail.com', '0933456789', '2002-03-15'),
('Đỗ Thu Hà', 'ha.do05@gmail.com', '0965566778', '1999-09-08');


INSERT INTO Borrow_Card (BorrowID, BookID, ReaderID, Borrowing_date, Return_date)
VALUES
('PM001', 1, 1, '2026-04-01', '2026-04-10'),
('PM002', 2, 2, '2026-04-03', '2026-04-12'),
('PM003', 3, 3, '2026-04-05', '2026-04-15'),
('PM004', 4, 4, '2026-04-07', '2026-04-17'),
('PM005', 5, 5, '2026-04-10', '2026-04-20');

INSERT INTO Borrow_Detail (BorrowID, BookID, borrowed_state, borrowing_fee)
VALUES
('PM001', 1, FALSE, 10000),
('PM002', 2, TRUE, 15000),
('PM003', 3, FALSE, 12000),
('PM004', 4, TRUE, 20000),
('PM005', 5, FALSE, 8000);


SET SQL_SAFE_UPDATES = 0;

UPDATE Book
SET Quantity = Quantity + 5 
WHERE Author = 'Nguyễn Nhật Ánh';

DELETE FROM Reader
WHERE Email IS NULL;


-- phần 4
SELECT * FROM Book
WHERE Year_Of_Release >= 2015 AND Year_Of_Release <=2023;

SELECT r.ReaderName, bc.BorrowID
FROM Reader r
JOIN Borrow_Card bc ON r.ReaderID = bc.ReaderID
WHERE MONTH(bc.Borrowing_date) = 4
AND YEAR(bc.Borrowing_date) = 2026;

SELECT b.*
FROM Book b
JOIN Borrow_Card bc ON b.BookID = bc.BookID
WHERE bc.BorrowID = 'PM004';


SELECT r.ReaderName, r.Phone
FROM Reader r
JOIN Borrow_Card bc ON r.ReaderID = bc.ReaderID
JOIN Book b ON bc.BookID = b.BookID
WHERE b.BookName = 'Lập trình SQL căn bản';


SELECT bc.BorrowID, b.BookName, bd.borrowed_state
FROM Borrow_Card bc
JOIN Borrow_Detail bd ON bc.BorrowID = bd.BorrowID
JOIN Book b ON bd.BookID = b.BookID
WHERE b.Author = 'Jack London';