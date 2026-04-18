CREATE table Books(BookID int primary key,Title varchar(100),category Varchar(50));
CREATE table Students(StudentID int primary key,Name varchar(100));
CREATE table IssuedBooks(IssueID int primary key,BookID int,StudentID int,IssueDate DATE,ReturnDate DATE);

INSERT into Books VALUES(1,'Java Basics','Education');
INSERT into Books VALUES(2,'Python Guide','Education');
INSERT into Books VALUES(3,'History of India','History');
INSERT into Books VALUES(4,'Science Today','Science');

SELECT * FROM Books;

INSERT into Students VALUES(101,'Sai');
INSERT into Students VALUES(102,'Ravi');
INSERT into Students VALUES(103,'Anjali');

SELECT * FROM Students;

INSERT into IssuedBooks VALUES(1,1,101,'2026-03-25',NULL);
INSERT into IssuedBooks VALUES(2,2,102,'2026-04-10','2026-04-15');
INSERT into IssuedBooks VALUES(3,3,103,'2026-03-30',NULL);
INSERT into IssuedBooks VALUES(4,4,101,'2026-04-15',NULL);

SELECT * FROM IssuedBooks;

-- Remove inactive students
DELETE FROM Students WHERE StudentID NOT IN(SELECT StudentID FROM IssuedBooks);


-- Most popular category
SELECT b.category,COUNT(*) as TotalBorrowed FROM IssuedBooks i JOIN Books b on i.BookID=b.BookID GROUP BY b.category;

-- Overdue books (more than 14 days)
SELECT s.Name,b.Title,i.IssueDate FROM IssuedBooks i JOIN Students s ON i.StudentID=s.StudentID JOIN Books b on i.BookID=b.BookID WHERE i.ReturnDate IS NULL AND i.IssueDate< CURDATE() - INTERVAL 14 DAY;;



