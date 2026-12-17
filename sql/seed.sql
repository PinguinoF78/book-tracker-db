INSERT INTO users (username) VALUES ('cristy');
INSERT INTO books (title, page_count) VALUES ('Emma', 474), ('Persuasion', 249);
INSERT INTO reads (user_id, book_id, status, rating, finished_on)
VALUES (1, 1, 'read', 4.50, '2026-11-02'),
       (1, 2, 'read', 4.75, '2026-12-05');