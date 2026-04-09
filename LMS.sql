create database Library;

use Library;

create table Books(
BookID int primary key not null,
Book_Name varchar(20),
Genre varchar(10),
Author varchar(20),
Title varchar(20),
Publisher varchar(20));

INSERT INTO Books (BookID, Book_Name, Genre, Author, Title, Publisher) 
VALUES
(1, 'The Silent Sea', 'Mystery', 'John Doe', 'The Voyage', 'Oceanic Press'),
(2, 'Beyond Horizons', 'Sci-Fi', 'Jane Smith', 'Space Quest', 'Galactic Books'),      
(3, 'The Time Keeper', 'Fantasy', 'Alice Brown', 'Chrono Tales', 'Fantasy House'),
(4, 'Deep Blue', 'Adventure', 'Mark Twain', 'Ocean Depths', 'SeaWorld Publishing'),
(5, 'Cursed Kingdom', 'Fantasy', 'Rick Sanchez', 'Fate of Kings', 'Royalty Press'),
(6, 'Quantum Shadows', 'Sci-Fi', 'Elon Musk', 'Into the Void', 'SpaceX Books'),
(7, 'Desert Mirage', 'Thriller', 'Tom Hardy', 'Lost in Sands', 'Adventure Works'),
(8, 'The Forgotten World', 'Historical', 'Emily Bronte', 'Old Times', 'Vintage Reads'),
(9, 'Journey to Mars', 'Sci-Fi', 'Neil Armstrong', 'Red Planet', 'Space Odyssey Press'),
(10, 'Haunted Manor', 'Horror', 'Stephen King', 'Dark Secrets', 'Fright Books');

select * from Books;

------------------------------------------------

create table Publisher (
Pub_ID int primary key not null, 
Pub_Name varchar(20),
Address varchar(30),
Contact bigint);

INSERT INTO Publisher (Pub_ID, Pub_Name, Address, Contact) VALUES
(1, 'Oceanic Press', '123 Sea Breeze Ave', 9876543210),
(2, 'Galactic Books', '42 Cosmic Blvd', 9123456789),
(3, 'Fantasy House', '789 Enchanted St', 8765432109),
(4, 'SeaWorld Publishing', '55 Oceanview Dr', 9988776655),
(5, 'Royalty Press', '101 Castle Way', 8899665544),
(6, 'SpaceX Books', '321 Mars Lane', 7654321098),
(7, 'Adventure Works', '67 Explorer Rd', 9234567890),
(8, 'Vintage Reads', '12 Old Town Rd', 9345678901),
(9, 'Space Odyssey Press', '88 Galaxy Ct', 9456789012),
(10, 'Fright Books', '666 Horror Blvd', 9567890123);

select *from Publisher

----------------------------------

create table Member(
Member_ID int primary key not null,
Member_Name varchar(20),
Mem_Add varchar(30),
Mem_Email varchar(30),
Mem_Phone bigint);

INSERT INTO Member (Member_ID, Member_Name, Mem_Add, Mem_Email, Mem_Phone) VALUES
(1, 'John Smith', '123 Maple St', 'john.smith@email.com', 9876543210),
(2, 'Alice Brown', '456 Oak Ave', 'alice.brown@email.com', 9123456789),
(3, 'Michael Johnson', '789 Pine Rd', 'michael.johnson@email.com', 8765432109),
(4, 'Emily White', '101 Birch Blvd', 'emily.white@email.com', 9988776655),
(5, 'Robert Davis', '202 Cedar Dr', 'robert.davis@email.com', 8899665544),
(6, 'Jessica Taylor', '303 Willow Ln', 'jessica.taylor@email.com', 7654321098),
(7, 'David Wilson', '404 Elm St', 'david.wilson@email.com', 9234567890),
(8, 'Sophia Moore', '505 Spruce Ct', 'sophia.moore@email.com', 9345678901),
(9, 'James Lee', '606 Redwood Dr', 'james.lee@email.com', 9456789012),
(10, 'Linda Harris', '707 Cypress Way', 'linda.harris@email.com', 9567890123);

select *from Member

--------------------------

create table Librarian(
Lib_ID int primary key not null, 
Lib_Name varchar(20),
Lib_mail varchar(30),
Lib_con bigint);

INSERT INTO Librarian (Lib_ID, Lib_Name, Lib_mail, Lib_con) VALUES
(1, 'Anna Green', 'anna.green@library.com', 9876543210),
(2, 'Brian Adams', 'brian.adams@library.com', 9123456789),
(3, 'Catherine Clark', 'catherine.clark@library.com', 8765432109),
(4, 'Daniel Evans', 'daniel.evans@library.com', 9988776655),
(5, 'Emma Ford', 'emma.ford@library.com', 8899665544),
(6, 'Frank Harris', 'frank.harris@library.com', 7654321098),
(7, 'Grace King', 'grace.king@library.com', 9234567890),
(8, 'Henry Lewis', 'henry.lewis@library.com', 9345678901),
(9, 'Irene Morgan', 'irene.morgan@library.com', 9456789012),
(10, 'Jack Nelson', 'jack.nelson@library.com', 9567890123);

select *from Librarian

------------------------------

create table Reservation (
Res_ID int primary key not null,
Res_Date date,
Member_ID int foreign key references Member(Member_ID),
BookID int foreign key references Books(BookID))

INSERT INTO Reservation (Res_ID, BookID, Member_ID, Payment_ID, Res_Date) VALUES
(1, 1, 2, 1, '2023-01-10'),
(2, 1, 3, 1, '2023-01-10'),
(3, 1, 4, 2, '2023-01-10'),
(4, 2, 5, 2, '2022-05-12'),
(5, 2, 6, 3, '2022-05-12'),
(6, 3, 7, 3, '2021-03-20'),
(7, 3, 8, 4, '2021-03-20'),
(8, 4, 9, 4, '2020-10-25'),
(9, 4, 1, 5, '2020-10-25'),
(10, 5, 2, 5, '2023-06-18');

select *from Reservation

--------------------------------------

create table Fine(
Fine_ID int primary key not null,
Fine_Date date,
Amount int,
BookID int foreign key references Books(BookID));

INSERT INTO Fine (Fine_ID, BorrowID, BookID, Payment_ID, Fine_Date, Amount) VALUES

(1, 1, 1, 1, '2023-01-15', 5.00),
(2, 1, 1, 2, '2023-01-15', 7.00),
(3, 2, 1, 3, '2023-01-15', 8.50),
(4, 2, 2, 4, '2022-05-20', 6.00),
(5, 3, 2, 5, '2022-05-20', 9.00),
(6, 3, 3, 6, '2021-03-10', 4.50),
(7, 4, 3, 7, '2021-03-10', 10.00),
(8, 5, 4, 8, '2020-10-25', 15.00),
(9, 5, 4, 9, '2020-10-25', 12.00),
(10, 6, 5, 10, '2023-06-18', 11.00);

select *from Fine

-------------------------------------------------

alter table Fine add BorrowID int foreign key references Borrow(BorrowID);
alter table Fine add Payment_ID int foreign key references Payments(Payment_ID);


create table Book_Category (
Cat_ID int primary key not null,
Cat_Name varchar(20),
No_of_books int);

INSERT INTO Book_Category (Cat_ID, Cat_Name, No_of_books) VALUES
(1, 'Science Fiction', 50),
(2, 'Fantasy', 75),
(3, 'Mystery', 40),
(4, 'Historical', 30),
(5, 'Horror', 20),
(6, 'Romance', 60),
(7, 'Adventure', 55),
(8, 'Biography', 25),
(9, 'Self-Help', 45),
(10, 'Thriller', 35);

select *from Book_Category

-----------------------------

create table Author(
Author_ID int primary key not null,
Author_Name varchar(20),
Nationality varchar(10));

INSERT INTO Author (Author_ID, Author_Name, Nationality) VALUES
(1, 'John Doe', 'American'),
(2, 'Jane Smith', 'British'),
(3, 'Carlos Ruiz', 'Spanish'),
(4, 'Akira Yamamoto', 'Japanese'),
(5, 'Emily Bronte', 'British'),
(6, 'Leo Tolstoy', 'Russian'),
(7, 'Gabriel Garcia', 'Colombian'),
(8, 'Maya Angelou', 'American'),
(9, 'Haruki Murakami', 'Japanese'),
(10, 'Chinua Achebe', 'Nigerian');

select *from Author

-----------------------------

create table Payments(
Payment_ID int primary key not null,
Sender_Acc_No bigint,
Receiver_Acc_No bigint,
Payment_Mode varchar(10),
Payment_Amount int,
Payment_Gateway varchar(10));

alter table Payments add BorrowID int foreign key references Borrow(BorrowID);

INSERT INTO Payments (Payment_ID, Sender_Acc_No, Receiver_Acc_No, Payment_Mode, Payment_Amount, Payment_Gateway) VALUES
(1, 123456789012, 987654321098, 'Credit', 150, 'PayPal'),
(2, 234567890123, 876543210987, 'Debit', 200, 'Stripe'),
(3, 345678901234, 765432109876, 'Credit', 50, 'Square'),
(4, 456789012345, 654321098765, 'Debit', 300, 'Venmo'),
(5, 567890123456, 543210987654, 'Credit', 120, 'Payoneer'),
(6, 678901234567, 432109876543, 'Debit', 75, 'ApplePay'),
(7, 789012345678, 321098765432, 'Credit', 400, 'GooglePay'),
(8, 890123456789, 210987654321, 'Debit', 600, 'Wise'),
(9, 901234567890, 109876543210, 'Credit', 250, 'TransferWise'),
(10, 123098456789, 987012345678, 'Debit', 175, 'Alipay');

select *from Payments

----------------------------------------


create table Review(
Review_ID int primary key not null,
Rating float,
Comments varchar(30),
Review_Date date,
BookID int foreign key references Books(BookID),
Member_ID int foreign key references Member(Member_ID));


INSERT INTO Review (Review_ID, Rating, Comments, Review_Date, BookID, Member_ID) VALUES
(1, 4.5, 'Great read!', '2024-02-01', 1, 1),
(2, 3.0, 'It was okay.', '2024-02-02', 2, 2),
(3, 5.0, 'Absolutely loved it!', '2024-02-03', 3, 3),
(4, 4.0, 'Very engaging story.', '2024-02-04', 4, 4),
(5, 2.5, 'Not my cup of tea.', '2024-02-05', 5, 5),
(6, 3.5, 'Interesting concepts.', '2024-02-06', 6, 6),
(7, 4.8, 'A masterpiece!', '2024-02-07', 7, 7),
(8, 3.2, 'Good, but slow at times.', '2024-02-08', 8, 8),
(9, 4.0, 'Well-written and fun.', '2024-02-09', 9, 9),
(10, 5.0, 'Incredible! Highly recommend.', '2024-02-10', 10, 10),
(11, 3.0, 'Average story, decent characters.', '2024-02-11', 1, 2),
(12, 4.5, 'Enjoyed it a lot.', '2024-02-12', 2, 3),
(13, 5.0, 'Best book I read this year!', '2024-02-13', 3, 4),
(14, 2.0, 'Didn’t enjoy it at all.', '2024-02-14', 4, 5),
(15, 4.3, 'Thought-provoking and well written.', '2024-02-15', 5, 6),
(16, 3.7, 'Pretty good, would read again.', '2024-02-16', 6, 7),
(17, 4.9, 'An instant classic!', '2024-02-17', 7, 8),
(18, 2.8, 'Had high hopes, but it fell flat.', '2024-02-18', 8, 9),
(19, 4.1, 'Solid storytelling.', '2024-02-19', 9, 10),
(20, 3.6, 'Not bad, but not great either.', '2024-02-20', 10, 1);

select *from Review

--------------------------------------------


CREATE TABLE Borrow (
    BorrowID INT ,            
    BookID INT NOT NULL,                                
    Member_ID INT NOT NULL,                              
    BorrowDate DATE NOT NULL,
	PRIMARY KEY (BorrowID),
	FOREIGN KEY (BookID) REFERENCES Books(BookID),   
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID));

INSERT INTO Borrow (BorrowID, BookID, Member_ID, BorrowDate) VALUES
(3, 2, 1, '2022-01-15'),
(7, 5, 2, '2024-02-03'),
(1, 2, 4, '2020-01-12'),      
(8, 3, 5, '2022-04-18'),
(2, 7, 1, '2023-09-22'),      
(5, 9, 7, '2022-01-10'),
(4, 5, 10, '2024-09-15'),     
(10, 4, 2, '2021-02-27'),     
(9, 3, 9, '2022-08-05'),      
(6, 10, 5, '2020-04-01');     

select *from Borrow

----------------------------------------

CREATE TABLE BooksAudit (
    AuditID INT IDENTITY PRIMARY KEY,
    ChangeType VARCHAR(10), -- Type of change (INSERT, UPDATE, DELETE)
    BookID INT,
    Book_Name VARCHAR(20),
    Genre VARCHAR(10),
    Author VARCHAR(20),
    Title VARCHAR(20),
    Publisher VARCHAR(20),
    ChangedBy VARCHAR(50), -- User who made the change
    ChangeDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

alter table BooksAudit add Actions nvarchar(max)

truncate table Borrow;

-- 1. Write a query to list all books along with their publisher names and contact details using a join on Books and Publisher tables.

SELECT Books.Book_Name, Books.Author, Publisher.Pub_Name AS Publisher_Name, 
 Publisher.Address AS Publisher_Address, Publisher.Contact AS Publisher_Contact
FROM Books JOIN Publisher ON 
 Books.Publisher = Publisher.Pub_Name;

 -- 2. Write a query to list all members who borrowed books along with the name of the book, author, and the respective publisher.

 SELECT Member.Member_Name, Books.Book_Name, Books.Author, 
 Publisher.Pub_Name AS Publisher_Name
FROM Reservation JOIN Member ON 
Reservation.Member_ID = Member.Member_ID
JOIN Books ON 
Reservation.BookID = Books.BookID
JOIN Publisher ON 
Books.Publisher = Publisher.Pub_Name;


-- 3. Write a query to find which author has written the most number of books.
SELECT Author, COUNT(BookID) AS Book_Count
FROM Books
GROUP BY Author
ORDER BY Book_Count DESC
;

-- 4. Write a query to display publishers ordered by the total number of books they have published
SELECT Publisher.Pub_Name, COUNT(Books.BookID) AS total_books
FROM Publisher 
LEFT JOIN Books  ON Books.Publisher = Publisher.Pub_Name
GROUP BY Publisher.Pub_Name
ORDER BY total_books DESC;

-- 5. Write a query to display each member along with the total number of books they have borrowed. 
SELECT Member.Member_ID, Member.Member_Name, COUNT(Borrow.BookID) AS total_borrowed_books
FROM Member 
LEFT JOIN Borrow ON Member.Member_ID = Borrow.Member_ID
GROUP BY Member.Member_ID, Member.Member_Name
ORDER BY total_borrowed_books DESC;

-- 6. Write a query to find the most borrowed book for each genre

SELECT Books.Genre, Books.Book_Name, Books.BookID, borrow_counts.borrow_count
FROM Books 
JOIN (SELECT BookID, COUNT(*) AS borrow_count
FROM Borrow
GROUP BY BookID) AS borrow_counts 
ON Books.BookID = borrow_counts.BookID
JOIN (SELECT Genre, MAX(borrow_count) AS max_borrow
FROM Books
JOIN (SELECT BookID, COUNT(*) AS borrow_count
      FROM Borrow
      GROUP BY BookID
)AS borrow_counts 
ON Books.BookID = borrow_counts.BookID
GROUP BY Genre
) AS max_borrows 
ON Books.Genre = max_borrows.Genre AND borrow_counts.borrow_count = max_borrows.max_borrow
ORDER BY Books.Genre;

-- 7. Write a query to calculate the average month and year for the books borrowed 

SELECT Borrow.BorrowID, AVG(month(Borrow.BorrowDate)) AS average_borrow_date, AVG(Year(Borrow.BorrowDate)) as average_borrow_year
FROM Borrow 
join (select BookID from Books
Group by Books.BookID) as book_id
on Borrow.BookID= book_id.BookID
group by BorrowID, BorrowDate;

-- 8. Write a query to list all members who borrowed books of the genre ‘Sci-Fi'.

SELECT m.Member_ID, m.Member_Name
FROM Member m
JOIN Borrow b ON m.Member_ID = b.Member_ID
JOIN Books bk ON b.BookID = bk.BookID
WHERE bk.Genre = 'Sci-Fi';

-- 9. Write a query to find members who borrowed books from more than one genre

SELECT m.Member_ID, m.Member_Name
FROM Member m
JOIN Borrow b ON m.Member_ID = b.Member_ID
JOIN Books bk ON b.BookID = bk.BookID
GROUP BY m.Member_ID, m.Member_Name
HAVING COUNT(DISTINCT bk.Genre) > 1;

-- 10. Calculate the average rating for books that have been reserved at least once

SELECT b.BookID, b.title, AVG(Review.Rating) AS average_rating
FROM Books b
JOIN Reservation r 
ON b.BookID = r.BookID
JOIN Review  ON b.BookID = Review.BookID
WHERE r.BookID IS NOT NULL
GROUP BY b.BookID, b.title;

-- 11. Calculate the total number of books reserved and the total amount of fines collected

SELECT r.Res_ID , b.BookID,
    SUM(f.amount) AS total_fines_collected
FROM Books b
LEFT JOIN 
    Reservation r ON r.BookID = b.BookID
join Fine f on 
f.BookID= r.BookID
Group by r.Res_ID, f.Amount, b.BookID
order by f.Amount desc;

-- 12. Write a query to find the total members who have made payments of all books reserved for each genre.

SELECT b.genre, COUNT(DISTINCT r.member_id) AS total_members_paid_all_reserved_books, r.Res_ID, p.Payment_ID
FROM Reservation r
JOIN 
    Books b ON r.BookID = b.BookID
JOIN 
   Payments p ON r.Payment_ID = p.Payment_ID
JOIN 
    Member m ON r.member_id = m.member_id
WHERE r.member_id NOT IN (SELECT r1.member_id 
						  FROM Reservation r1 
						  LEFT JOIN Payments p1 ON 
		r1.Payment_ID = p1.Payment_ID
        WHERE p1.payment_id IS NULL
    )
GROUP BY b.genre, r.Res_ID, p.Payment_ID;

-- 13.  Write a SQL Query to Identify publishers, name of the books,
--their average ratings and the name of the mebers who purchased the books with an average review rating above 4

SELECT pub.Pub_Name, AVG(r.rating) AS average_rating, m.Member_Name, b.Book_Name
FROM Publisher pub
JOIN Books b ON 
pub.Pub_Name = b.Publisher
JOIN Review r 
ON b.BookID = r.BookID
JOIN Member m 
ON r.Member_ID = m.Member_ID
GROUP BY m.Member_Name, pub.Pub_Name, b.Book_Name
HAVING 
    AVG(r.Rating) > 4;


--14 Write a SQL query the number of books written by "Author Name."

--DYNAMIC FUNCTION---

CREATE FUNCTION GetTotalBooksByAuthor(@author_name VARCHAR(50))
RETURNS INT
AS
BEGIN
    DECLARE @book_count INT;

    SELECT @book_count = COUNT(*)
    FROM Books
    WHERE Author = @author_name;

    RETURN @book_count;
END;

SELECT dbo.GetTotalBooksByAuthor('Alice Brown') AS TotalBooks;
SELECT dbo.GetTotalBooksByAuthor('Michael Johnson') AS TotalBooks;
SELECT dbo.GetTotalBooksByAuthor('Linda Harris') AS TotalBooks;
SELECT dbo.GetTotalBooksByAuthor('James Lee') AS TotalBooks;

--15 Write a query a trigger to automatically update the Genre of a book to "Unknown" if it is set to NULL during an update operation on the Books table.

--TRIGGER---

CREATE TRIGGER UpdateGenreToUnknown
ON Books
AFTER UPDATE
AS
BEGIN
    -- Update the Genre to 'Unknown' if it is set to NULL
    UPDATE Books
    SET Genre = 'Unknown'
    WHERE Genre IS NULL
      AND BookID IN (
          SELECT BookID FROM Inserted
      );
END;

-- Update Genre to NULL for BookID = 1
UPDATE Books
SET Genre = NULL
WHERE BookID = 1;

-- Verify the result
SELECT * FROM Books WHERE BookID = 1;


--16 Write a sql query to  Create a stored procedure that takes a Genre as an input and returns the count of books available in that genre. 
--Test the procedure with different genres like "Sci-Fi" and "Fantasy." etc.

--STORED PROCEDURE--

CREATE PROCEDURE CountBooksByGenre
    @genre_name VARCHAR(50)
AS
BEGIN
    DECLARE @book_count INT;

    -- Query to count the number of books in the given genre
    SELECT @book_count = COUNT(*)
    FROM Books
    WHERE Genre = @genre_name;

    -- Return the count of books
    SELECT @book_count AS BookCount;
END;

EXEC CountBooksByGenre @genre_name = 'Sci-Fi';
EXEC CountBooksByGenre @genre_name = 'Fantasy';
EXEC CountBooksByGenre @genre_name = 'Mystery';
EXEC CountBooksByGenre @genre_name = 'Horror';
EXEC CountBooksByGenre @genre_name = 'Romance';

--17  write a sql query to  Write a cursor that retrieves all books by a specific publisher
--(e.g., "Galactic Books") and displays their names and genres.

--CURSOR--

CREATE PROCEDURE GetBooksByPublisher(@publisher_name VARCHAR(50))
AS
BEGIN
    -- Declare a cursor to iterate over the results
    DECLARE @book_name NVARCHAR(max)
	DECLARE @book_genre NVARCHAR(max)
	DECLARE book_cursor CURSOR FOR
        SELECT Book_Name, Genre FROM Books WHERE Publisher = @publisher_name;

    OPEN book_cursor;

    FETCH NEXT FROM book_cursor INTO @book_name, @book_genre;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT 'Book Name: ' + @book_name + ', Genre: ' + @book_genre; -- Or use a more appropriate output method, like returning a result set

        FETCH NEXT FROM book_cursor INTO @book_name, @book_genre;
    END

    CLOSE book_cursor;
    DEALLOCATE book_cursor;
END;

EXEC GetBooksByPublisher @publisher_name = 'Galactic Books'
EXEC GetBooksByPublisher @publisher_name = 'Fantasy House'
EXEC GetBooksByPublisher @publisher_name = 'SeaWorld Publishing'


drop procedure GetBooksByPublisher

---------------------------------------------------------------


CREATE FUNCTION CircleArea (@radius FLOAT)
RETURNS FLOAT
AS
BEGIN
    RETURN (PI() * @radius * @radius);
END;

SELECT dbo.CircleArea(5) AS AreaOfCircle;
---------------------------------------------------


SELECT COUNT(*) AS TotalRecords FROM Books;
SELECT AVG(BookID) AS AverageValue FROM Books;
SELECT SUM(BookID) AS TotalSum FROM Books;
SELECT MAX(BookID) AS MaxValue FROM Books;
SELECT MIN(BookID) AS MinValue FROM Books;

