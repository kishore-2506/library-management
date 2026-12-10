USE library_db;

-- 1. All books in the Database category
SELECT title, author FROM books WHERE category = 'Database';

-- 2. Books currently borrowed (not yet returned), with member name (JOIN)
SELECT m.name, b.title, br.borrow_date, br.due_date
FROM borrowings br
JOIN members m ON m.member_id = br.member_id
JOIN books   b ON b.book_id   = br.book_id
WHERE br.return_date IS NULL;

-- 3. Number of books borrowed by each member (GROUP BY)
SELECT m.name, COUNT(br.borrow_id) AS total_borrowed
FROM members m
LEFT JOIN borrowings br ON br.member_id = m.member_id
GROUP BY m.member_id, m.name
ORDER BY total_borrowed DESC;

-- 4. Most borrowed books (GROUP BY + ORDER BY + LIMIT)
SELECT b.title, COUNT(*) AS times_borrowed
FROM borrowings br
JOIN books b ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC
LIMIT 3;

-- 5. Books returned late (returned after due date)
SELECT m.name, b.title, br.due_date, br.return_date,
       DATEDIFF(br.return_date, br.due_date) AS days_late
FROM borrowings br
JOIN members m ON m.member_id = br.member_id
JOIN books   b ON b.book_id   = br.book_id
WHERE br.return_date > br.due_date;

-- 6. Members who have never borrowed a book (subquery)
SELECT name FROM members
WHERE member_id NOT IN (SELECT member_id FROM borrowings);

-- 7. Available copies of each book (copies minus currently borrowed)
SELECT b.title,
       b.copies - COUNT(br.borrow_id) AS available_copies
FROM books b
LEFT JOIN borrowings br
       ON br.book_id = b.book_id AND br.return_date IS NULL
GROUP BY b.book_id, b.title, b.copies;

-- 8. View: overdue books (not returned and past the due date)
CREATE OR REPLACE VIEW overdue_books AS
SELECT m.name, b.title, br.due_date
FROM borrowings br
JOIN members m ON m.member_id = br.member_id
JOIN books   b ON b.book_id   = br.book_id
WHERE br.return_date IS NULL AND br.due_date < CURDATE();

SELECT * FROM overdue_books;
