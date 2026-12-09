Домашнее задание 

Марталлер Вадим

задача1
Запрос в pgAdmin4:
SELECT
    s.store_id,
    s.address_id,
    COUNT(DISTINCT c.customer_id) AS покупатели,
    st.first_name AS имя,
    st.last_name AS фамилия
FROM store s
JOIN customer c
    ON s.store_id = c.store_id
JOIN staff st
    ON s.store_id = st.store_id
GROUP BY
    s.store_id,
    s.address_id,
    st.staff_id,
    st.first_name,
    st.last_name
HAVING COUNT(DISTINCT c.customer_id) > 300;

Рез-т:
store_id adress_id покупатели имя фамилия
1	1	326	"Mike"	"Hillyer"

задача2
Запрос в pgAdmin4:
SELECT COUNT(*)
FROM film
WHERE length > ((SELECT avg (length) FROM film));
Рез-т: 489

задача3
SELECT
    DATE_TRUNC('month', p.payment_date) AS месяц,
    SUM(p.amount) AS сумма_платежей,
    COUNT(DISTINCT r.rental_id) AS всего_чеков
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
GROUP BY месяц
ORDER BY SUM(amount) DESC
LIMIT 1;

Рез-т:
"месяц"	"сумма_платежей"	"всего_чеков"
"2007-04-01 00:00:00"	28559.46	6752

задача4
Запрос в pgAdmin4:
SELECT CONCAT(s.last_name, ' ', s.first_name) AS продавец,
COUNT(p.payment_id) AS количество_продаж,
CASE
    WHEN COUNT(p.payment_id) > 8000 THEN 'да'
    ELSE 'нет'
END AS "премия"
FROM staff s
JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.last_name, s.first_name;
Рез-т:
"продавец"	"количество_продаж"	"премия"
"Hillyer Mike"	7292	"нет"
"Stephens Jon"	7304	"нет"

задача5*
Запрос в pgAdmin4:
SELECT
    f.film_id,
    f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
    JOIN rental r
        ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);
Рез-т на скриншоте 5