use OnlineBookstore
show tables
select * from Books
select * from Customers
select * from Orders

-- Retrieve the total number of books sold for each genre
SELECT b.Genre, SUM(o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b 
    ON o.Book_ID = b.Book_ID
GROUP BY b.Genre;

-- Find the average price of books in the "Biography" genre
select avg(Price) as avg_price 
from Books 
where Genre ="Biography";

-- List customers who have placed at least 2 orders

select s.name,o.quantity
from customers s join orders o
on s.Customer_id = o.Customer_id 
where quantity >=2
order by quantity asc;

-- Find the most frequently ordered book
SELECT b.Title, b.Author, SUM(o.Quantity) AS Total_Ordered
FROM Orders o
JOIN Books b 
    ON o.Book_ID = b.Book_ID
GROUP BY b.Book_ID, b.Title, b.Author
ORDER BY Total_Ordered DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre
select title,Author,Genre,price from books 
where Genre ="Fantasy"
order by price desc
limit 3

-- Retrieve the total quantity of books sold by each author
SELECT b.Author, SUM(o.Quantity) AS Total_Books_Sold
FROM Books b
JOIN Orders o
    ON o.Book_ID = b.Book_ID
GROUP BY b.Author
ORDER BY Total_Books_Sold DESC;

-- List the cities where customers who spent over $30 in total are located
SELECT c.City, c.Country, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.City, c.Country
HAVING SUM(o.Total_Amount) > 30;


-- Find the customer who spent the most on orders
SELECT c.Customer_ID, c.Name, c.City, c.Country, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name, c.City, c.Country
ORDER BY Total_Spent DESC
LIMIT 1;

-- Calculate the stock remaining after fulfilling all orders
SELECT 
    b.Book_ID,
    b.Title,
    b.Stock - IFNULL(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock;


