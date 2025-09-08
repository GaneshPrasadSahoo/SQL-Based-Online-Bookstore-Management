CREATE DATABASE OnlineBookstore;
use OnlineBookstore
CREATE TABLE Books (
    Book_ID int PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
CREATE TABLE Customers (
    Customer_ID int PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
CREATE TABLE Orders (
    Order_ID int PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

select * from Books
select * from Customers
select * from Orders


-- question 
-- 1) Retrive all books in the "Fiction" genera
select * from Books where genre like "Fiction%"
-- or 
select * from Books where genre = "Fiction"


-- 2) Find books Published After the year 1950
select * from Books where Published_Year >= 1950 order by Published_Year asc

-- 3)  List all customers From the Canada
select * from customers where Country="canada"
-- 4) show order placed in november 2023
select * 
from orders 
where Date_format(Order_Date,"%Y-%m")="2023-11";

-- 5) Retrive the total stock of books Available
select sum(Stock) as  total_booksAvailable   from books 

-- 6) Find the details of the most expensive books

-- it show the top 10 expensive books
select title,author,Genre,Published_year,price from books order by price desc limit 10
 -- or 
 -- most expensive books.
SELECT Title, Author, Genre, Published_Year, Price
FROM Books
WHERE Price = (SELECT MAX(Price) FROM Books);

-- 7) Show all customers who ordered more then 1 quintity of a book
select * from orders where Quantity > 1 order by Quantity asc

-- 8) Retrive All orders where the total amount exceeds $20
select * from orders
 where Total_amount >= 20 
 order by Total_amount asc
 
 -- 9 ) list all genres available in the books table
 select 
 Distinct Genre from books 
 
 -- 10)Find the book With the lowest stock
 SELECT * FROM Books 
ORDER BY stock 
LIMIT 1;
-- or
select * from books where stock=(select min(stock) from books) limit 1

-- 11) calculate the total revenue generated from all orders 
SELECT SUM(Total_Amount) AS Revenue
FROM Orders;

-- 0r
select sum(b.price * o.quantity) as revenue 
from Orders o 
join books b on o.book_id =b.book_id;
