-- Task 4: SQL Joins (SQLite)
-- Dataset: Chinook Database

-- 1. Orders with customer details (INNER JOIN)
SELECT 
	i.InvoiceId,
	i.InvoiceDate,
	i.Total,
	c.CustomerId,
	c.FirstName || ' ' || c.LastName AS CustomerName,
	c.Country FROM Invoice i 
	INNER JOIN Customer c ON i.CustomerId = c.CustomerId;

-- 2. Customers who never placed any orders (LEFT JOIN)
SELECT 
	c.CustomerId,
	c.FirstName || ' ' || c.LastName AS CustomerName,
	c.Country FROM Customer c 
	LEFT JOIN Invoice i ON c.CustomerId = i.CustomerId 
	WHERE i.InvoiceId IS NULL;

-- 3. Revenue per product
SELECT 
	t.TrackId,
	t.Name AS TrackName,
	SUM(il.UnitPrice * il.Quantity) AS TotalRevenue 
	FROM InvoiceLine il 
	INNER JOIN Track t ON il.TrackId = t.TrackId 
	GROUP BY t.TrackId, t.Name 
	ORDER BY TotalRevenue DESC;

-- 4. Category-wise revenue
SELECT 
	g.Name AS Genre,
	SUM(il.UnitPrice * il.Quantity) AS CategoryRevenue 
	FROM InvoiceLine il 
	INNER JOIN Track t ON il.TrackId = t.TrackId 
	INNER JOIN Genre g ON t.GenreId = g.GenreId 
	GROUP BY g.Name 
	ORDER BY CategoryRevenue DESC;

-- 5. Sales in USA between dates
SELECT 
	i.InvoiceId,
	i.InvoiceDate,
	i.Total,
	c.Country FROM Invoice i 
	INNER JOIN Customer c ON i.CustomerId = c.CustomerId 
	WHERE c.Country = 'USA'AND i.InvoiceDate 
	BETWEEN '2012-01-01' AND '2013-12-31';

-- 6. Counting all Data	
SELECT COUNT(*) FROM Invoice;

	
