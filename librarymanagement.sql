DROP TABLE IF EXISTS BorrowRecords;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Books;

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    PublishedYear INT,
    CopiesAvailable INT
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FullName VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15)
);

CREATE TABLE BorrowRecords (
    BorrowID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Books VALUES
(1, '1984', 'George Orwell', 1949, 5),
(2, 'To Kill a Mockingbird', 'Harper Lee', 1960, 3),
(3, 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 4);

INSERT INTO Members VALUES
(101, 'Alice Johnson', 'alice@example.com', '123-456-7890'),
(102, 'Bob Smith', 'bob@example.com', '098-765-4321');

INSERT INTO BorrowRecords VALUES
(1001, 101, 1, '2025-08-01', NULL),
(1002, 102, 3, '2025-08-05', '2025-08-10');

SELECT Title, Author, CopiesAvailable FROM Books WHERE CopiesAvailable > 0;

SELECT b.Title, br.BorrowDate, br.ReturnDate
FROM BorrowRecords br
JOIN Books b ON br.BookID = b.BookID
WHERE br.MemberID = 101;

UPDATE Books SET CopiesAvailable = CopiesAvailable - 1 WHERE BookID = 1;

UPDATE BorrowRecords SET ReturnDate = '2025-08-15' WHERE BorrowID = 1001;
UPDATE Books SET CopiesAvailable = CopiesAvailable + 1 WHERE BookID = 1;

INSERT INTO Members (MemberID, FullName, Email, Phone) VALUES (103, 'Charlie Green', 'charlie@example.com', '555-555-5555');

INSERT INTO Books (BookID, Title, Author, PublishedYear, CopiesAvailable) VALUES (4, 'Moby Dick', 'Herman Melville', 1851, 2);
