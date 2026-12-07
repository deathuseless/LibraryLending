# Library Lending Management

A MySQL database for managing a library's members, books, branches, loans, fines, and reservations, plus a set of 10 sample queries.

## Files

- `library_lending_management.sql` creates the database, tables, and sample data.
- `library_queries.sql` contains the 10 query tasks.

## How to Run

1. Run `library_lending_management.sql` first to create the database and data.
2. Run `library_queries.sql` to execute the queries.

```bash
mysql -u root -p < library_lending_management.sql
mysql -u root -p < library_queries.sql
```

## Tables

Membership_Type, Member, Genre, Publisher, Author, Book, Book_Author, Branch, Staff, Book_Copy, Loan, Fine, Payment, Reservation, Book_Review

## Queries Covered

1. UPDATE with arithmetic expressions
2. Subquery with an aggregate function
3. Join of three tables
4. NOT LIKE with wildcards
5. Column aliases with calculated values
6. CROSS JOIN
7. MIN, MAX, and AVG
8. GROUP BY with HAVING
9. AND / OR conditions
10. EXPLAIN
