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
INSERT INTO books (title, page_count) VALUES ('The Great Gatsby', 180);

-- OLD 6. Put that book on your "want" shelf, then list the shelf
-- INSERT INTO reads (user_id, book_id, status) VALUES (1, 3, 'want');
-- SELECT b.title, r.status
-- FROM reads r
-- JOIN books b ON b.book_id = r.book_id
-- WHERE r.user_id = 1;

-- the above query lists all the books, not just the "want" shelf. see below for the corrected query.

-- 6. Put that book on your "want" shelf, then list the shelf
INSERT INTO reads (user_id, book_id, status) VALUES (1, 3, 'want');
SELECT b.title, r.status
FROM reads r
JOIN books b ON b.book_id = r.book_id
WHERE r.user_id = 1 AND r.status = 'want';