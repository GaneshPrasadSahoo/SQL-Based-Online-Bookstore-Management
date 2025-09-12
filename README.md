# 📚 SQL-Based Online Bookstore Management

This project demonstrates how to design and query a **relational database** for an **online bookstore** using SQL.  
It includes **basic, intermediate, and advanced queries** for managing books, customers, and orders.

---

## 🚀 Features
- Database schema for **Books**, **Customers**, and **Orders**
- Queries for:
  - Retrieving and filtering data
  - Aggregating sales and revenue
  - Ranking and advanced analytics
- Real-world bookstore use cases

---

## 🗄️ Database Schema

```sql
CREATE DATABASE OnlineBookstore;
USE OnlineBookstore;

-- Books Table
CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

-- Customers Table
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

-- Orders Table
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

📊 Sample Queries
🔹 Part 1 – Basic to Intermediate Queries

1.Retrieve all books in the Fiction genre
 SELECT * FROM Books WHERE Genre = 'Fiction';

2.Find books published after 1950
 SELECT * FROM Books WHERE Published_Year >= 1950 ORDER BY Published_Year ASC;

3.List all customers from Canada
 SELECT * FROM Customers WHERE Country = 'Canada';

4.Show orders placed in November 2023
  SELECT * 
FROM Orders 
WHERE DATE_FORMAT(Order_Date, "%Y-%m") = "2023-11";

5.Retrieve the total stock of books available
SELECT SUM(Stock) AS total_booksAvailable FROM Books;

6.Find the most expensive books
SELECT Title, Author, Genre, Published_Year, Price
FROM Books
WHERE Price = (SELECT MAX(Price) FROM Books);

7.Show customers who ordered more than 1 quantity of a book
SELECT * FROM Orders WHERE Quantity > 1 ORDER BY Quantity ASC;

8.Retrieve orders where total amount > $20
SELECT * FROM Orders WHERE Total_Amount >= 20 ORDER BY Total_Amount ASC;

9.List all unique genres available
SELECT DISTINCT Genre FROM Books;

10.Find the book with the lowest stock
SELECT * FROM Books WHERE Stock = (SELECT MIN(Stock) FROM Books);

11.Calculate the total revenue
SELECT SUM(Total_Amount) AS Revenue FROM Orders;


🔹 Part 2 – Intermediate to Advanced Queries

1.Total number of books sold for each genre
SELECT b.Genre, SUM(o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Genre;

2.Average price of books in the Biography genre
SELECT AVG(Price) AS avg_price 
FROM Books 
WHERE Genre = 'Biography';

3.Customers who placed at least 2 orders
SELECT c.Name, COUNT(o.Order_ID) AS Total_Orders
FROM Customers c 
JOIN Orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Name
HAVING COUNT(o.Order_ID) >= 2;

4.Most frequently ordered book
SELECT b.Title, b.Author, SUM(o.Quantity) AS Total_Ordered
FROM Orders o
JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Book_ID, b.Title, b.Author
ORDER BY Total_Ordered DESC
LIMIT 1;

5.Top 3 most expensive Fantasy books
SELECT Title, Author, Genre, Price 
FROM Books 
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

6.Total quantity of books sold by each author
SELECT b.Author, SUM(o.Quantity) AS Total_Books_Sold
FROM Books b
JOIN Orders o ON o.Book_ID = b.Book_ID
GROUP BY b.Author
ORDER BY Total_Books_Sold DESC;

7.Cities where customers spent over $30
SELECT c.City, c.Country, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.City, c.Country
HAVING SUM(o.Total_Amount) > 30;

8.Customer who spent the most on orders
SELECT c.Customer_ID, c.Name, c.City, c.Country, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name, c.City, c.Country
ORDER BY Total_Spent DESC
LIMIT 1;

9.Calculate remaining stock after fulfilling orders
SELECT b.Book_ID, b.Title,
       b.Stock - IFNULL(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock;

10.Top 3 customers in each country by spending
SELECT Customer_ID, Name, Country, Total_Spent
FROM (
    SELECT c.Customer_ID, c.Name, c.Country,
           SUM(o.Total_Amount) AS Total_Spent,
           RANK() OVER (PARTITION BY c.Country ORDER BY SUM(o.Total_Amount) DESC) AS rank_in_country
    FROM Customers c
    JOIN Orders o ON c.Customer_ID = o.Customer_ID
    GROUP BY c.Customer_ID, c.Name, c.Country
) ranked
WHERE rank_in_country <= 3;

11.Best-selling book in each genre
SELECT Genre, Title, Total_Sold
FROM (
    SELECT b.Genre, b.Title, SUM(o.Quantity) AS Total_Sold,
           RANK() OVER (PARTITION BY b.Genre ORDER BY SUM(o.Quantity) DESC) AS rnk
    FROM Books b
    JOIN Orders o ON b.Book_ID = o.Book_ID
    GROUP BY b.Genre, b.Title
) ranked
WHERE rnk = 1;


🛠️ Technologies Used
-SQL (MySQL / MariaDB)
-Database design (Normalization, Relationships)
-Window functions & aggregation

📂 Project Structure
SQL-Based-Online-Bookstore-Management/
│-- schema.sql       # Database schema (tables)
│-- queries_part1.sql # Basic - Intermediate queries
│-- queries_part2.sql # Intermediate - Advanced queries
│-- README.md        # Documentation


🔗 GitHub Repository :https://github.com/GaneshPrasadSahoo/SQL-Based-Online-Bookstore-Management
Linkedin :https://www.linkedin.com/in/ganesh-prasad-sahoo-775346293/


✨ Author
👨‍💻 **Ganesh Prasad Sahoo**  
🔹 Data Analyst & Data Scientist  
🔹 Passionate about SQL, Data Analytics, Database Design,ML Model Development,Deep Learning,Dashboard Creation
