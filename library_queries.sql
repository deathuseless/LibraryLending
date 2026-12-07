USE LibraryLendingManagement;

UPDATE Membership_Type
SET AnnualFee = AnnualFee * 1.10
WHERE MembershipTypeID = 1;

UPDATE Book
SET CopiesAvailable = CopiesAvailable - 1
WHERE BookID = 4;

SELECT TypeName, AnnualFee FROM Membership_Type WHERE TypeName = 'Standard';
SELECT Title, CopiesAvailable FROM Book WHERE Title = 'The Hobbit';

SELECT FineID, LoanID, Amount, Reason
FROM Fine
WHERE Amount > (SELECT AVG(Amount) FROM Fine);

SELECT l.LoanID,
       CONCAT(m.FirstName, ' ', m.LastName) AS MemberName,
       b.Title,
       l.DateBorrowed,
       l.DueDate
FROM Loan l
JOIN Member m ON l.MemberID = m.MemberID
JOIN Book   b ON l.BookID   = b.BookID
WHERE l.DateReturned IS NULL
ORDER BY l.DueDate ASC;

SELECT BookID, Title, Author
FROM Book
WHERE Title NOT LIKE 'The%';

SELECT TypeName,
       AnnualFee,
       ROUND(AnnualFee / 12, 2) AS MonthlyFee
FROM Membership_Type;

SELECT m.MemberID,
       CONCAT(m.FirstName, ' ', m.LastName) AS MemberName,
       br.BranchID,
       br.BranchName
FROM Member m
CROSS JOIN Branch br;

SELECT MIN(Amount) AS LowestFine,
       MAX(Amount) AS HighestFine,
       AVG(Amount) AS AverageFine
FROM Fine;

SELECT PaymentMethod,
       COUNT(*)        AS TotalPayments,
       SUM(AmountPaid) AS TotalPaid
FROM Payment
GROUP BY PaymentMethod
HAVING COUNT(*) >= 1
   AND SUM(AmountPaid) > 50;

SELECT FineID, LoanID, Amount, Reason
FROM Fine
WHERE (Reason = 'Overdue book' AND Amount >= 50)
   OR Reason = 'Lost cover';

EXPLAIN
SELECT BookID, Title, CopiesAvailable
FROM Book
WHERE GenreID = 1
  AND CopiesAvailable > 2;
