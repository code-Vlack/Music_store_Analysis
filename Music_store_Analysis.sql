/* Q1: Who is the senior most employee based on job title? */
SELECT title, first_name, last_name
FROM employee
Order BY levels DESC
LIMIT 1;

/* Q2: Which countries have the most Invoices? */
SELECT COUNT(*) AS c,billing_country
FROM invoice
GROUP BY billing_country
ORDER BY c DESC;

/* Q3: What are top 3 values of total invoice? */
SELECT total
FROM invoice
ORDER BY total DESC
LIMIT 3;

/* Q4: Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. 
Write a query that returns one city that has the highest sum of invoice totals. 
Return both the city name & sum of all invoice totals */
SELECT billing_city,SUM(total) AS TotalInvoices
FROM invoice
GROUP BY billing_city
ORDER BY TotalInvoices DESC
LIMIT 1;

/* Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer. 
Write a query that returns the person who has spent the most money.*/
SELECT c.customer_id,first_name,last_name,SUM(total) AS MoneySpend
FROM customer as c
JOIN Invoice AS i
ON c.customer_id=i.customer_id
GROUP BY c.customer_id
ORDER BY MoneySpend DESC
LIMIT 1;

/* Q6: Write query to return the email, first name, last name, & Genre of all Rock Music listeners. 
Return your list ordered alphabetically by email starting with A. */
SELECT DISTINCT email,first_name,last_name
FROM customer AS c
JOIN invoice as i
ON c.customer_id=i.customer_id
JOIN invoice_line AS il
ON i.invoice_id=il.invoice_id
WHERE track_id IN(
	SELECT track_id 
	FROM track AS t
	JOIN genre AS g
	ON t.genre_id=g.genre_id
	WHERE g.name LIKE 'Rock'
)
ORDER BY email;

/*Method 2 */
SELECT email, first_name, last_name,g.name AS Genre_Name
FROM customer AS c
JOIN invoice AS i
ON c.customer_id=i.customer_id
JOIN invoice_line AS il
ON i.invoice_id=il.invoice_id
JOIN track AS t
ON il.track_id=t.track_id
JOIN genre AS g
ON t.genre_id=g.genre_id
WHERE g.name LIKE 'Rock'
ORDER BY email;

/*Q7: Let's invite the artists who have written the most rock music in our dataset. 
Write a query that returns the Artist name and total track count of the top 10 rock bands.*/
SELECT a.artist_id,a.name,COUNT(a.artist_id) AS NoOfSongs
FROM track AS t
JOIN album as ab
ON t.album_id=ab.album_id
JOIN artist AS a
ON ab.artist_id = a.artist_id
JOIN genre AS g
ON t.genre_id=g.genre_id
WHERE g.name LIKE 'Rock'
GROUP BY a.artist_id
ORDER BY NoOfSongs DESC
LIMIT 10;

/* Q8: Return all the track names that have a song length longer than the average song length. 
Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first. */
SELECT track.name,milliseconds
FROM track 
WHERE milliseconds > (
	SELECT AVG(milliseconds) AS avg_track_length
	FROM track)

ORDER BY milliseconds DESC;