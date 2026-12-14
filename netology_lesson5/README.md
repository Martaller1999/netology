Домашнее задание 

Марталлер Вадим

задача1
Запрос в pgAdmin4:
SELECT 
    pg_size_pretty(SUM(pg_indexes_size(relid))) AS общий_размер_индексов,
    pg_size_pretty(SUM(pg_relation_size(relid))) AS общий_размер_таблиц,
    ROUND(
        (SUM(pg_indexes_size(relid))::numeric / NULLIF(SUM(pg_table_size(relid)), 0)) * 100, 
        2
    ) AS процентное_соотношение
FROM pg_catalog.pg_statio_user_tables;

Рез-т:
"общий_размер_индексов"	"общий_размер_таблиц"	"процентное_соотношение"
"3064 kB"	"3488 kB"	81.14

задача2
анализ и оптимизация SQL-запроса

выявленые проблемы:

1. Использование функции DATE() в WHERE:
DATE(p.payment_date) = '2005-07-30'
Применение функции к индексируемому столбцу может препятствовать использованию обычного B-tree индекса
2. Неявное соединение таблиц:
Использование перечисления таблиц через запятую усложняет чтение и анализ запроса, проще юзать `INNER JOIN`.
3. Отсутствие условия соединения film и inventory:
В исходном запросе таблица `film` не связана с остальными таблицами. Это приводит к декартову произведению и значительному увеличению количества обрабатываемых строк.
4. SUM() OVER():
Оконная функция сохраняет исходные строки и вычисляет сумму для каждой группы. Если требуется получить итоговую сумму по клиенту и фильму, эффективнее использовать обычную агрегацию `GROUP BY`.
5. DISTINCT:
Оператор требует дополнительной обработки для устранения дубликатов. При использовании правильной группировки `GROUP BY` он становится лишним

Исправленный запрос

SELECT
    CONCAT(c.last_name, ' ', c.first_name) AS customer_name,
    SUM(p.amount) AS total_amount
FROM payment p
INNER JOIN rental r
    ON p.payment_date = r.rental_date
INNER JOIN customer c
    ON r.customer_id = c.customer_id
INNER JOIN inventory i
    ON r.inventory_id = i.inventory_id
INNER JOIN film f
    ON i.film_id = f.film_id
WHERE p.payment_date >= TIMESTAMP '2005-07-30 00:00:00'
  AND p.payment_date < TIMESTAMP '2005-07-31 00:00:00'
GROUP BY
    c.customer_id,
    c.last_name,
    c.first_name,
    f.film_id,
    f.title;


Внесённые изменения

- Заменена функция `DATE()` на фильтрацию по временному диапазону, что позволяет использовать обычный индекс по `payment_date`.
- Неявные соединения заменены на `INNER JOIN`.
- Добавлено условие соединения `film` и `inventory`, устранено декартово произведение.
- `SUM() OVER()` заменено на простенькую `SUM()`.
- Добавлен `GROUP BY`, позволяющий получить сумму платежей по каждому клиенту и фильму
- Удалён `DISTINCT`, т.к. группировка исключает повторение групп