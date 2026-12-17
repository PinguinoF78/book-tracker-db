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