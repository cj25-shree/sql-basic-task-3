-- Task 3: SQL Basics
-- Database: Chinook

-- 1. View tables
SHOW TABLES;

-- 2. Verify total records
SELECT COUNT(*) FROM Invoice;
SELECT COUNT(*) FROM Customer;
SELECT COUNT(*) FROM InvoiceLine;

-- 3. Basic SELECT to understand data
SELECT * FROM Invoice LIMIT 10;
SELECT * FROM Customer LIMIT 10;

-- 4. Filtering using WHERE
-- Find invoices from USA customers
SELECT *
FROM Invoice
WHERE BillingCountry = 'USA';

-- 5. Sorting using ORDER BY
-- Top invoices by total amount
SELECT InvoiceId, CustomerId, Total
FROM Invoice
ORDER BY Total DESC
LIMIT 10;

-- 6. Aggregations with GROUP BY
-- Total sales by country
SELECT BillingCountry,
       SUM(Total) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
ORDER BY TotalSales DESC;

-- 7. Average invoice value per country
SELECT BillingCountry,
       AVG(Total) AS AvgInvoiceValue
FROM Invoice
GROUP BY BillingCountry;

-- 8. HAVING clause
-- Countries with sales greater than 1000
SELECT BillingCountry,
       SUM(Total) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 1000
ORDER BY TotalSales DESC;

-- 9. BETWEEN for date range
-- Monthly sales report
SELECT *
FROM Invoice
WHERE InvoiceDate BETWEEN '2012-01-01' AND '2012-01-31';

-- 10. LIKE for pattern search
-- Customers whose name starts with 'A'
SELECT FirstName, LastName, Email
FROM Customer
WHERE FirstName LIKE 'A%';

-- 11. COUNT with GROUP BY
-- Number of invoices per customer
SELECT CustomerId,
       COUNT(*) AS InvoiceCount
FROM Invoice
GROUP BY CustomerId
ORDER BY InvoiceCount DESC;

-- 12. Top 5 customers by total spend (INTERVIEW QUESTION)
SELECT c.CustomerId,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       SUM(i.Total) AS TotalSpend
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, CustomerName
ORDER BY TotalSpend DESC
LIMIT 5;
