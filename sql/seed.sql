INSERT INTO users (username) VALUES ('cristy');

INSERT INTO books (title, page_count)
VALUES ('Emma', 474), ('Persuasion', 249), ('The Great Gatsby', 180);
-- added the great gatsby book here instead of practice.sql to avoid duplicates when running practice.sql multiple times

INSERT INTO reads (user_id, book_id, status, rating, finished_on)
VALUES (1, 1, 'read', 4.50, '2026-11-02'),
       (1, 2, 'read', 4.75, '2026-12-05'),
       (1, 3, 'want', NULL, NULL);

INSERT INTO authors (name)
VALUES ('Jane Austen'), ('F. Scott Fitzgerald');

INSERT INTO book_authors (book_id, author_id)
VALUES (1, 1), (2, 1), (3, 2);

INSERT INTO shelves (user_id, name)
SELECT user_id, 'Classics' FROM users WHERE username = 'cristy';

INSERT INTO shelf_books (shelf_id, book_id)
SELECT s.shelf_id, b.book_id
FROM shelves s
JOIN books b ON b.title IN ('Emma', 'The Great Gatsby')
WHERE s.name = 'Classics';