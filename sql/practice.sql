-- 1. Show all books, longest first
SELECT * FROM books
ORDER BY page_count DESC;

-- 2. Show only books with more than 300 pages
SELECT * FROM books
WHERE page_count > 300;

-- 3. Show each finished book's title next to its rating
SELECT b.title, r.rating
FROM reads r
JOIN books b ON b.book_id = r.book_id
WHERE r.status = 'read';

-- 4. Find the average page count of all books
-- SELECT AVG(page_count) FROM books;
-- the above query shows a lot of zeros; to tidy it up, we can round the average to 1 decimal place
SELECT ROUND(AVG(page_count), 1) FROM books;

-- 5. Add a new book you like to the books table
-- commenting it out because I already added it in seed.sql
-- INSERT INTO books (title, page_count) VALUES ('The Great Gatsby', 180);

-- OLD 6. Put that book on your "want" shelf, then list the shelf
-- INSERT INTO reads (user_id, book_id, status) VALUES (1, 3, 'want');
-- SELECT b.title, r.status
-- FROM reads r
-- JOIN books b ON b.book_id = r.book_id
-- WHERE r.user_id = 1;

-- the above query lists all the books, not just the "want" shelf. see below for the corrected query.

-- 6. Put that book on your "want" shelf, then list the shelf
-- commenting it out because I already added it in seed.sql
-- INSERT INTO reads (user_id, book_id, status) VALUES (1, 3, 'want');
-- SELECT b.title, r.status
-- FROM reads r
-- JOIN books b ON b.book_id = r.book_id
-- WHERE r.user_id = 1 AND r.status = 'want';


-- write a query that shows each book's title next to its author's name. 
-- Needs 2 JOINs: books to book_authors, then book_authors to authors.
-- sort the results by author name, then by book title.
SELECT b.title, a.name
FROM books b
JOIN book_authors ba ON ba.book_id = b.book_id
JOIN authors a ON a.author_id = ba.author_id
ORDER BY a.name, b.title;

-- show each author and how many books they have, with the most books first.
SELECT a.name, COUNT(*) AS book_count
FROM authors a
JOIN book_authors ba ON ba.author_id = a.author_id
GROUP BY a.author_id, a.name
ORDER BY book_count DESC;

-- show the titles of all books on your "Classics" shelf.
SELECT b.title
FROM books b
JOIN shelf_books sb ON sb.book_id = b.book_id
JOIN shelves s ON s.shelf_id = sb.shelf_id
JOIN users u ON u.user_id = s.user_id -- added this join to filter by user (two users could each have a "Classics" shelf, so this is to get only yours)
WHERE s.name = 'Classics' AND u.username = 'cristy';
