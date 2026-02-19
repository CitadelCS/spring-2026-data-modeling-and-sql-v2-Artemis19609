INSERT INTO library.PUBLISHER (Name, Address, Phone)
VALUES
    ('Pearson', '221 River St, Hoboken, NJ', '201-555-1001'),
    ('McGraw-Hill', '1325 Avenue of the Americas, NY', '212-555-2002'),
    ('OReilly Media', '1005 Gravenstein Hwy N, CA', '707-555-3003');

INSERT INTO library.LIBRARY_BRANCH (Branch_id, Branch_name, Address)
VALUES
    (1, 'Main Branch', '100 Main St'),
    (2, 'Science Branch', '200 Science Rd'),
    (3, 'Downtown Branch', '300 Market St');

INSERT INTO library.BORROWER (Card_no, Name, Address, Phone)
VALUES
    (101, 'Alice Johnson', '12 Oak St', '843-555-1111'),
    (102, 'Brian Smith', '34 Pine St', '843-555-2222'),
    (103, 'Catherine Lee', '56 Maple St', '843-555-3333');

INSERT INTO library.BOOK (Book_id, Title, Publisher_name)
VALUES
    (1001, 'Database Systems', 'Pearson'),
    (1002, 'Operating Systems', 'McGraw-Hill'),
    (1003, 'Learning SQL', 'OReilly Media');

INSERT INTO library.BOOK_AUTHORS (Book_id, Author_name)
VALUES
    (1001, 'Thomas Connolly'),
    (1002, 'Abraham Silberschatz'),
    (1003, 'Alan Beaulieu');

INSERT INTO library.BOOK_COPIES (Book_id, Branch_id, No_of_copies)
VALUES
    (1001, 1, 5),
    (1002, 2, 3),
    (1003, 3, 4);

INSERT INTO library.BOOK_LOANS (Book_id, Branch_id, Card_no, Date_out, Due_date)
VALUES
    (1001, 1, 101, '2026-02-01', '2026-02-15'),
    (1002, 2, 102, '2026-02-03', '2026-02-17'),
    (1003, 3, 103, '2026-02-05', '2026-02-19');

