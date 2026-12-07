
DROP DATABASE IF EXISTS LibraryLendingManagement;
CREATE DATABASE LibraryLendingManagement CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE LibraryLendingManagement;

SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE Membership_Type (
    MembershipTypeID INT AUTO_INCREMENT PRIMARY KEY,
    TypeName         VARCHAR(50)   NOT NULL,
    MaxBooks         INT           NOT NULL,
    LoanDays         INT           NOT NULL,
    AnnualFee        DECIMAL(8,2)  NOT NULL
);

CREATE TABLE Member (
    MemberID         INT AUTO_INCREMENT PRIMARY KEY,
    MembershipDate   DATE          NOT NULL,
    FirstName        VARCHAR(50)   NOT NULL,
    LastName         VARCHAR(50)   NOT NULL,
    Email            VARCHAR(100),
    Phone            VARCHAR(20),
    MembershipTypeID INT,
    FOREIGN KEY (MembershipTypeID) REFERENCES Membership_Type(MembershipTypeID)
);

CREATE TABLE Genre (
    GenreID     INT AUTO_INCREMENT PRIMARY KEY,
    GenreName   VARCHAR(50)  NOT NULL,
    Description VARCHAR(150)
);

CREATE TABLE Publisher (
    PublisherID   INT AUTO_INCREMENT PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL,
    Country       VARCHAR(50),
    Website       VARCHAR(100)
);

CREATE TABLE Author (
    AuthorID    INT AUTO_INCREMENT PRIMARY KEY,
    AuthorName  VARCHAR(100) NOT NULL,
    Nationality VARCHAR(50),
    BirthYear   SMALLINT
);

CREATE TABLE Book (
    BookID          INT AUTO_INCREMENT PRIMARY KEY,
    ISBN            CHAR(13),
    CopiesAvailable INT          NOT NULL DEFAULT 0,
    Title           VARCHAR(150) NOT NULL,
    Author          VARCHAR(100),
    Genre           VARCHAR(50),
    GenreID         INT,
    PublisherID     INT,
    FOREIGN KEY (GenreID)     REFERENCES Genre(GenreID),
    FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
);

CREATE TABLE Book_Author (
    BookAuthorID INT AUTO_INCREMENT PRIMARY KEY,
    BookID       INT NOT NULL,
    AuthorID     INT NOT NULL,
    FOREIGN KEY (BookID)   REFERENCES Book(BookID),
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID)
);

CREATE TABLE Branch (
    BranchID   INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    Address    VARCHAR(150),
    Phone      VARCHAR(20)
);

CREATE TABLE Staff (
    StaffID   INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    Position  VARCHAR(50),
    HireDate  DATE,
    BranchID  INT,
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);

CREATE TABLE Book_Copy (
    CopyID        INT AUTO_INCREMENT PRIMARY KEY,
    BookID        INT NOT NULL,
    BranchID      INT NOT NULL,
    CopyCondition VARCHAR(20) NOT NULL DEFAULT 'Good',
    ShelfLocation VARCHAR(20),
    FOREIGN KEY (BookID)   REFERENCES Book(BookID),
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);

CREATE TABLE Loan (
    LoanID       INT AUTO_INCREMENT PRIMARY KEY,
    MemberID     INT  NOT NULL,
    BookID       INT  NOT NULL,
    DateBorrowed DATE NOT NULL,
    DueDate      DATE NOT NULL,
    DateReturned DATE NULL,
    StaffID      INT,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (BookID)   REFERENCES Book(BookID),
    FOREIGN KEY (StaffID)  REFERENCES Staff(StaffID)
);

CREATE TABLE Fine (
    FineID   INT AUTO_INCREMENT PRIMARY KEY,
    LoanID   INT NOT NULL,
    Amount   DECIMAL(8,2) NOT NULL,
    FineDate DATE NOT NULL,
    Reason   VARCHAR(100),
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID)
);

CREATE TABLE Payment (
    PaymentID     INT AUTO_INCREMENT PRIMARY KEY,
    FineID        INT NOT NULL,
    AmountPaid    DECIMAL(8,2) NOT NULL,
    PaymentDate   DATE NOT NULL,
    PaymentMethod VARCHAR(30),
    FOREIGN KEY (FineID) REFERENCES Fine(FineID)
);

CREATE TABLE Reservation (
    ReservationID   INT AUTO_INCREMENT PRIMARY KEY,
    MemberID        INT NOT NULL,
    BookID          INT NOT NULL,
    ReservationDate DATE NOT NULL,
    Status          VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (BookID)   REFERENCES Book(BookID)
);

CREATE TABLE Book_Review (
    ReviewID   INT AUTO_INCREMENT PRIMARY KEY,
    MemberID   INT NOT NULL,
    BookID     INT NOT NULL,
    Rating     TINYINT NOT NULL,
    Comment    VARCHAR(255),
    ReviewDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (BookID)   REFERENCES Book(BookID)
);

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO Membership_Type (TypeName, MaxBooks, LoanDays, AnnualFee) VALUES
('Standard', 3,  14, 200.00),
('Student',  5,  14, 100.00),
('Senior',   4,  21, 100.00),
('Premium',  10, 30, 500.00),
('Family',   8,  21, 350.00);

INSERT INTO Member (MemberID, MembershipDate, FirstName, LastName, Email, Phone, MembershipTypeID) VALUES
(1, '2023-06-15', 'Juan',  'Dela Cruz', 'juan.delacruz@email.com', '0917-111-2222', 1),
(2, '2023-08-01', 'Maria', 'Santos',    'maria.santos@email.com',  '0918-222-3333', 2),
(3, '2024-01-10', 'Pedro', 'Reyes',     'pedro.reyes@email.com',   '0919-333-4444', 3),
(4, '2024-03-22', 'Ana',   'Garcia',    'ana.garcia@email.com',    '0920-444-5555', 4),
(5, '2024-07-05', 'Jose',  'Mendoza',   'jose.mendoza@email.com',  '0921-555-6666', 5);

INSERT INTO Genre (GenreID, GenreName, Description) VALUES
(1, 'Fiction',    'Novels and imaginative storytelling'),
(2, 'Science',    'Science and nature writing'),
(3, 'History',    'Historical works and analysis'),
(4, 'Fantasy',    'Fantasy and speculative fiction'),
(5, 'Technology', 'Computing and engineering');

INSERT INTO Publisher (PublisherName, Country, Website) VALUES
('Scribner',      'United States',  'www.scribner.com'),
('Harper',        'United States',  'www.harpercollins.com'),
('Bantam Books',  'United States',  'www.bantam.com'),
('Allen & Unwin', 'United Kingdom', 'www.allenandunwin.com'),
('Prentice Hall', 'United States',  'www.pearson.com');

INSERT INTO Author (AuthorID, AuthorName, Nationality, BirthYear) VALUES
(1, 'F. Scott Fitzgerald', 'American', 1896),
(2, 'Harper Lee',          'American', 1926),
(3, 'Stephen Hawking',     'British',  1942),
(4, 'J.R.R. Tolkien',      'British',  1892),
(5, 'Robert C. Martin',    'American', 1952);

INSERT INTO Book (BookID, ISBN, CopiesAvailable, Title, Author, Genre, GenreID, PublisherID) VALUES
(1, '9780743273565', 3, 'The Great Gatsby',        'F. Scott Fitzgerald', 'Fiction',    1, 1),
(2, '9780061120084', 2, 'To Kill a Mockingbird',   'Harper Lee',          'Fiction',    1, 2),
(3, '9780553380163', 4, 'A Brief History of Time', 'Stephen Hawking',     'Science',    2, 3),
(4, '9780547928227', 5, 'The Hobbit',              'J.R.R. Tolkien',      'Fantasy',    4, 4),
(5, '9780132350884', 3, 'Clean Code',              'Robert C. Martin',    'Technology', 5, 5);

INSERT INTO Book_Author (BookID, AuthorID) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

INSERT INTO Branch (BranchName, Address, Phone) VALUES
('Main Library', '123 Rizal Avenue, Manila',         '02-8123-4567'),
('North Branch', '45 Quezon Boulevard, Quezon City', '02-8234-5678'),
('South Branch', '78 Alabang Road, Muntinlupa',      '02-8345-6789'),
('East Branch',  '12 Ortigas Street, Pasig',         '02-8456-7890'),
('West Branch',  '90 Taft Avenue, Pasay',            '02-8567-8901');

INSERT INTO Staff (FirstName, LastName, Position, HireDate, BranchID) VALUES
('Carla', 'Bautista',   'Head Librarian',    '2018-02-01', 1),
('Mark',  'Villanueva', 'Librarian',         '2019-06-15', 2),
('Liza',  'Ramos',      'Library Assistant', '2020-09-10', 3),
('Ramon', 'Cruz',       'Circulation Clerk', '2021-03-22', 4),
('Grace', 'Aquino',     'Librarian',         '2022-11-05', 5);

INSERT INTO Book_Copy (BookID, BranchID, CopyCondition, ShelfLocation) VALUES
(1, 1, 'Good',      'A-101'),
(2, 2, 'Excellent', 'B-205'),
(3, 3, 'Fair',      'C-310'),
(4, 4, 'Good',      'D-412'),
(5, 5, 'Excellent', 'E-519');

INSERT INTO Loan (LoanID, MemberID, BookID, DateBorrowed, DueDate, DateReturned, StaffID) VALUES
(1, 2, 3, '2025-01-07', '2025-01-21', '2025-01-20', 1),
(2, 3, 2, '2025-01-10', '2025-01-24', NULL,         2),
(3, 1, 4, '2025-01-12', '2025-01-26', '2025-01-25', 3),
(4, 4, 5, '2025-01-15', '2025-01-29', NULL,         4),
(5, 5, 1, '2025-01-18', '2025-02-01', '2025-01-30', 5);

INSERT INTO Fine (LoanID, Amount, FineDate, Reason) VALUES
(2, 50.00,  '2025-01-25', 'Overdue book'),
(4, 30.00,  '2025-01-30', 'Overdue book'),
(1, 20.00,  '2025-01-21', 'Minor page damage'),
(3, 100.00, '2025-01-26', 'Lost cover'),
(5, 15.00,  '2025-02-01', 'Late return');

INSERT INTO Payment (FineID, AmountPaid, PaymentDate, PaymentMethod) VALUES
(1, 50.00,  '2025-01-26', 'Cash'),
(2, 30.00,  '2025-01-31', 'GCash'),
(3, 20.00,  '2025-01-22', 'Cash'),
(4, 100.00, '2025-01-27', 'Credit Card'),
(5, 15.00,  '2025-02-02', 'Cash');

INSERT INTO Reservation (MemberID, BookID, ReservationDate, Status) VALUES
(1, 3, '2025-02-01', 'Pending'),
(2, 5, '2025-02-02', 'Fulfilled'),
(3, 4, '2025-02-03', 'Pending'),
(4, 1, '2025-02-04', 'Cancelled'),
(5, 2, '2025-02-05', 'Fulfilled');

INSERT INTO Book_Review (MemberID, BookID, Rating, Comment, ReviewDate) VALUES
(1, 4, 5, 'A wonderful adventure from start to finish.', '2025-02-01'),
(2, 3, 4, 'Challenging but fascinating.',                '2025-02-03'),
(3, 2, 5, 'A timeless classic.',                          '2025-02-05'),
(4, 5, 4, 'Very practical advice for developers.',        '2025-02-07'),
(5, 1, 3, 'Good story, slow in places.',                  '2025-02-09');
