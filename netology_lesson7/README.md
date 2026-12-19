Домашнее задание 

Марталлер Вадим

задача1
активный master-сервер и пассивный slave-сервер преимущества:

отказоустойчивость    |можно переклюиться на slave, данные копируются на резервный сервер, поэтому не надо создавать БД заново
управляемость         |простая архитектура с 1 осн-м серваком

master-сервер и несколько slave-серверов 
распределние нагрузки |за счёт нескольких серверов master частично освобождается от чтения
масштабируемость      |в случае чего можно добавить ещё slave-серваки
отказоустойчивость    |если отвалится один slave, другие продолжат работу

вывод: первое решение подходит для небольших решений, второе - для гораздо более крупных 

задача 2 и задача 3
см. скриншоты, а также докер компос файл
sql-запрос создания таблиц
CREATE TABLE users_profile (
    user_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    city VARCHAR(100),
    registration_date DATE
);

CREATE TABLE users_security (
    user_id BIGINT PRIMARY KEY,
    email VARCHAR(255) UNIQUE,
    password_hash TEXT,
    phone VARCHAR(30)
);

CREATE TABLE books_catalog (
    book_id BIGINT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    genre VARCHAR(100),
    year INT,
    price NUMERIC(10,2),
    store_id BIGINT
);

CREATE TABLE books_description (
    book_id BIGINT PRIMARY KEY,
    description TEXT
);

CREATE TABLE stores_info (
    store_id BIGINT PRIMARY KEY,
    store_name VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100)
);

CREATE TABLE stores_contacts (
    store_id BIGINT PRIMARY KEY,
    address TEXT,
    phone VARCHAR(30)
);

