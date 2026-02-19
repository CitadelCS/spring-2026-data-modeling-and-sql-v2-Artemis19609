DROP SCHEMA IF EXISTS library CASCADE;
CREATE SCHEMA library;

CREATE TABLE library.PUBLISHER (
                                   Name varchar(255) NOT NULL,
                                   Address varchar(255) NOT NULL,
                                   phone varchar(20) NOT NULL,
                                   PRIMARY KEY (Name)
);

CREATE TABLE library.LIBRARY_BRANCH (
                                        Branch_id int NOT NULL,
                                        Branch_name varchar(255) NOT NULL,
                                        Address varchar(255) NOT NULL,
                                        PRIMARY KEY (Branch_id)
);

CREATE TABLE library.BORROWER (
                                  Card_no int NOT NULL,
                                  Name varchar(255) NOT NULL,
                                  Address varchar(255) NOT NULL,
                                  phone varchar(20) NOT NULL,
                                  PRIMARY KEY (Card_no)
);

CREATE TABLE library.BOOK (
                              Book_id int NOT NULL,
                              Title varchar(255) NOT NULL,
                              Publisher_name varchar(255) NOT NULL,
                              PRIMARY KEY (Book_id),
                              FOREIGN KEY (Publisher_name) REFERENCES library.PUBLISHER(Name)
);

CREATE TABLE library.BOOK_AUTHORS (
                                      Book_id int NOT NULL,
                                      Author_name varchar(255) NOT NULL,
                                      PRIMARY KEY (Book_id, Author_name),
                                      FOREIGN KEY (Book_id) REFERENCES library.BOOK(Book_id)
);

CREATE TABLE library.BOOK_COPIES (
                                     Book_id int NOT NULL,
                                     Branch_id int NOT NULL,
                                     No_of_copies int,
                                     PRIMARY KEY (Book_id, Branch_id),
                                     FOREIGN KEY (Book_id) REFERENCES library.BOOK(Book_id),
                                     FOREIGN KEY (Branch_id) REFERENCES library.LIBRARY_BRANCH(Branch_id)
);

CREATE TABLE library.BOOK_LOANS (
                                    Book_id int NOT NULL,
                                    Branch_id int NOT NULL,
                                    Card_no int NOT NULL,
                                    Date_out DATE,
                                    Due_date DATE,
                                    PRIMARY KEY (Book_id, Branch_id, Card_no),
                                    FOREIGN KEY (Book_id) REFERENCES library.BOOK(Book_id),
                                    FOREIGN KEY (Branch_id) REFERENCES library.LIBRARY_BRANCH(Branch_id),
                                    FOREIGN KEY (Card_no) REFERENCES library.BORROWER(Card_no)
);

