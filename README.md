# 📚 Digital Library Management System

## 📌 Project Overview

The **Digital Library Management System** is a SQL-based database designed to manage books, students, and book borrowing activities in a library.

It helps:

* Track issued books
* Identify overdue returns
* Analyze borrowing trends

---

## 🎯 Objectives

* Manage books and student records efficiently
* Track book issue and return details
* Identify overdue books (not returned within 14 days)
* Analyze most popular book categories
* Maintain clean and structured data

---

## 🗂️ Database Schema

### 🔹 Books Table

Stores book details:

* `BookID` (Primary Key)
* `Title`
* `Category`

---

### 🔹 Students Table

Stores student information:

* `StudentID` (Primary Key)
* `Name`

---

### 🔹 IssuedBooks Table

Stores book issue records:

* `IssueID` (Primary Key)
* `BookID` (Foreign Key)
* `StudentID` (Foreign Key)
* `IssueDate`
* `ReturnDate`

---

## 🔗 Relationships

* One Book → Many Issued Records
* One Student → Many Borrowed Books

---

## 📊 Sample Data

The database includes:

* 4 Books
* 3 Students
* 4 Issued Book records

---

## 🔍 Sample Queries

### 1. 📌 Overdue Books (More than 14 Days)

```sql
SELECT s.Name, b.Title, i.IssueDate
FROM IssuedBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID
WHERE i.ReturnDate IS NULL
AND i.IssueDate < CURDATE() - INTERVAL 14 DAY;
```

---

### 2. 📌 Most Popular Book Categories

```sql
SELECT b.Category, COUNT(*) AS TotalBorrowed
FROM IssuedBooks i
JOIN Books b ON i.BookID = b.BookID
GROUP BY b.Category;
```

---

### 3. 📌 Remove Inactive Students

```sql
DELETE FROM Students
WHERE StudentID NOT IN (
    SELECT StudentID FROM IssuedBooks
);
```

---

## 🚀 How to Run

1. Create tables using SQL scripts
2. Insert sample data
3. Execute queries to generate reports
4. Modify data to test different scenarios

---

## 💡 Key Insights

* Helps identify overdue books efficiently
* Provides category-wise popularity analysis
* Ensures data cleanliness by removing inactive users

---

## 👩‍💻 Author

**Sai Tejaswini Puppala**

---

