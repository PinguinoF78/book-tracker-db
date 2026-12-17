CREATE TABLE users (
  user_id    int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username   text NOT NULL UNIQUE
);

CREATE TABLE books (
  book_id    int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title      text NOT NULL,
  page_count int CHECK (page_count > 0)
);

CREATE TABLE reads (
  read_id     int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id     int NOT NULL REFERENCES users,
  book_id     int NOT NULL REFERENCES books,
  status      text NOT NULL
              CHECK (status IN ('want', 'reading', 'read', 'dnf')),
  rating      numeric(3,2) CHECK (rating BETWEEN 0.25 AND 5),
  finished_on date
);

-- A book can have several authors and an author can have several books, so we need 2 new tables: authors, plus book_authors to link the two.
CREATE TABLE authors (
    author_id  int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       text NOT NULL
);

CREATE TABLE book_authors (
    book_id    int NOT NULL REFERENCES books,
    author_id  int NOT NULL REFERENCES authors,
    PRIMARY KEY (book_id, author_id)
);

