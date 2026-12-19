CREATE TABLE users_profile (
    user_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150)
);

CREATE TABLE users_security (
    user_id INTEGER PRIMARY KEY,
    password_hash TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE books_catalog (
    book_id INTEGER PRIMARY KEY,
    store_id INTEGER NOT NULL,
    title VARCHAR(200),
    author VARCHAR(150),
    price NUMERIC(10, 2)
);

CREATE TABLE books_description (
    book_id INTEGER PRIMARY KEY,
    description TEXT,
    publication_year INTEGER
);

CREATE TABLE stores_info (
    store_id INTEGER PRIMARY KEY,
    store_name VARCHAR(150),
    city VARCHAR(100)
);

CREATE TABLE stores_contacts (
    store_id INTEGER PRIMARY KEY,
    phone VARCHAR(30),
    address TEXT
);
