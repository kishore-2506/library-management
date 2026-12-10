USE library_db;

INSERT INTO members (name, email, join_date) VALUES
('Arun Kumar',  'arun@example.com',  '2025-06-10'),
('Divya R',     'divya@example.com', '2025-07-15'),
('Karthik S',   'karthik@example.com','2025-08-01'),
('Meena P',     'meena@example.com', '2025-09-20');

INSERT INTO books (title, author, category, copies) VALUES
('Database System Concepts', 'Silberschatz', 'Database', 3),
('Learning SQL',             'Alan Beaulieu', 'Database', 2),
('Clean Code',               'Robert Martin', 'Programming', 4),
('Introduction to Algorithms','Cormen',       'Programming', 2),
('Python Crash Course',      'Eric Matthes',  'Programming', 3);

INSERT INTO borrowings (member_id, book_id, borrow_date, due_date, return_date) VALUES
(1, 1, '2026-11-01', '2026-11-15', '2026-11-12'),
(1, 3, '2026-11-20', '2026-12-04', NULL),
(2, 2, '2026-11-05', '2026-11-19', '2026-11-25'),
(3, 3, '2026-11-10', '2026-11-24', '2026-11-22'),
(3, 5, '2026-12-01', '2026-12-15', NULL),
(2, 5, '2026-11-28', '2026-12-12', NULL);
