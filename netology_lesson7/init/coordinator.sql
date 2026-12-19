-- =========================================
-- 1. Подключение расширения postgres_fdw
-- =========================================

CREATE EXTENSION IF NOT EXISTS postgres_fdw;


-- =========================================
-- 2. Создание подключений к шардам
-- =========================================

CREATE SERVER shard1_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    host 'shard1',
    dbname 'appdb',
    port '5432'
);

CREATE SERVER shard2_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    host 'shard2',
    dbname 'appdb',
    port '5432'
);

CREATE SERVER shard3_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    host 'shard3',
    dbname 'appdb',
    port '5432'
);


-- =========================================
-- 3. Настройка доступа к шардам
-- =========================================

CREATE USER MAPPING FOR postgres
SERVER shard1_server
OPTIONS (
    user 'postgres',
    password 'postgres'
);

CREATE USER MAPPING FOR postgres
SERVER shard2_server
OPTIONS (
    user 'postgres',
    password 'postgres'
);

CREATE USER MAPPING FOR postgres
SERVER shard3_server
OPTIONS (
    user 'postgres',
    password 'postgres'
);


-- =========================================
-- 4. Создание локальных схем
-- =========================================

CREATE SCHEMA shard1;
CREATE SCHEMA shard2;
CREATE SCHEMA shard3;


-- =========================================
-- 5. Импорт таблиц с первого шарда
-- =========================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (
    users_profile,
    users_security,
    books_catalog,
    books_description,
    stores_info,
    stores_contacts
)
FROM SERVER shard1_server
INTO shard1;


-- =========================================
-- 6. Импорт таблиц со второго шарда
-- =========================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (
    users_profile,
    users_security,
    books_catalog,
    books_description,
    stores_info,
    stores_contacts
)
FROM SERVER shard2_server
INTO shard2;


-- =========================================
-- 7. Импорт таблиц с третьего шарда
-- =========================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (
    users_profile,
    users_security,
    books_catalog,
    books_description,
    stores_info,
    stores_contacts
)
FROM SERVER shard3_server
INTO shard3;


-- =========================================
-- 8. Объединение данных USERS
-- =========================================

CREATE VIEW all_users AS

SELECT
    p.user_id,
    p.first_name,
    p.last_name,
    p.email,
    s.is_active
FROM shard1.users_profile p
JOIN shard1.users_security s USING (user_id)

UNION ALL

SELECT
    p.user_id,
    p.first_name,
    p.last_name,
    p.email,
    s.is_active
FROM shard2.users_profile p
JOIN shard2.users_security s USING (user_id)

UNION ALL

SELECT
    p.user_id,
    p.first_name,
    p.last_name,
    p.email,
    s.is_active
FROM shard3.users_profile p
JOIN shard3.users_security s USING (user_id);


-- =========================================
-- 9. Объединение данных BOOKS
-- =========================================

CREATE VIEW all_books AS

SELECT
    c.book_id,
    c.store_id,
    c.title,
    c.author,
    c.price,
    d.description,
    d.publication_year
FROM shard1.books_catalog c
JOIN shard1.books_description d USING (book_id)

UNION ALL

SELECT
    c.book_id,
    c.store_id,
    c.title,
    c.author,
    c.price,
    d.description,
    d.publication_year
FROM shard2.books_catalog c
JOIN shard2.books_description d USING (book_id)

UNION ALL

SELECT
    c.book_id,
    c.store_id,
    c.title,
    c.author,
    c.price,
    d.description,
    d.publication_year
FROM shard3.books_catalog c
JOIN shard3.books_description d USING (book_id);


-- =========================================
-- 10. Объединение данных STORES
-- =========================================

CREATE VIEW all_stores AS

SELECT
    i.store_id,
    i.store_name,
    i.city,
    c.phone,
    c.address
FROM shard1.stores_info i
JOIN shard1.stores_contacts c USING (store_id)

UNION ALL

SELECT
    i.store_id,
    i.store_name,
    i.city,
    c.phone,
    c.address
FROM shard2.stores_info i
JOIN shard2.stores_contacts c USING (store_id)

UNION ALL

SELECT
    i.store_id,
    i.store_name,
    i.city,
    c.phone,
    c.address
FROM shard3.stores_info i
JOIN shard3.stores_contacts c USING (store_id);


-- =========================================
-- 11. Проверка подключений
-- =========================================

SELECT
    srvname
FROM pg_foreign_server;

-- Проверка объединённых представлений
SELECT * FROM all_users;
SELECT * FROM all_books;
SELECT * FROM all_stores;
