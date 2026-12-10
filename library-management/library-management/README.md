# Library Management System (SQL)

A simple MySQL database project that manages members, books and book borrowings for a library.

## Database design
- **members** (member_id, name, email, join_date)
- **books** (book_id, title, author, category, copies)
- **borrowings** (borrow_id, member_id, book_id, borrow_date, due_date, return_date)

`borrowings` links members and books through foreign keys (one member can borrow many books, one book can be borrowed many times).

## SQL concepts used
Primary and foreign keys, constraints (UNIQUE, NOT NULL, CHECK), INSERT, SELECT, WHERE, JOIN, LEFT JOIN, GROUP BY, ORDER BY, LIMIT, subqueries, date functions (DATEDIFF, CURDATE) and views.

## Files
| File | Purpose |
|---|---|
| `01_schema.sql` | Creates the database and tables |
| `02_sample_data.sql` | Inserts sample members, books and borrowings |
| `03_queries.sql` | Queries answering common library questions |

## How to run
1. Install MySQL and open MySQL Workbench or the command line.
2. Run the files in order:
   ```
   mysql -u root -p < 01_schema.sql
   mysql -u root -p < 02_sample_data.sql
   mysql -u root -p < 03_queries.sql
   ```

## Sample questions answered
- Which books are currently borrowed, and by whom?
- How many books has each member borrowed?
- Which books are the most popular?
- Which books were returned late?
- How many copies of each book are available?

## Tools
MySQL
