SELECT u.username,
       COUNT(*)          AS books_read,
       SUM(b.page_count) AS pages_read,
       ROUND(AVG(r.rating), 2) AS avg_rating
FROM reads r
JOIN users u ON u.user_id = r.user_id
JOIN books b ON b.book_id = r.book_id
WHERE r.status = 'read'
GROUP BY u.username;