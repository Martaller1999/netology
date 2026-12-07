Домашнее задание 

Марталлер Вадим

задача1
Запрос в pgAdmin4:
SELECT DISTINCT district
FROM address
WHERE district LIKE 'K%a'
  AND district NOT LIKE '% %'
ORDER BY district;

Рез-т:

"district"
1"Kaduna"
2"Kalmykia"
3"Kanagawa"
4"Karnataka"
5"Kerala"
6"Kitaa"
7"Ktahya"

задача2
Запрос в pgAdmin4:
SELECT *
FROM payment
WHERE payment_date >= '2005-06-15'
  AND payment_date < '2005-06-19'
  AND amount > 10.00
ORDER BY payment_date;
Рез-т:

Total rows: 0
(по данным филтьрам нету записей)

задача3
Запрос в pgAdmin4:
SELECT title, description, release_year, film_id
FROM film
ORDER BY release_year ASC
LIMIT 5;

Рез-т:
"title"	"description"	"release_year"	"film_id"
1"Grosse Wonderful"	"A Epic Drama of a Cat And a Explorer who must Redeem a Moose in Australia"	2006	384
2"Airport Pollock"	"A Epic Tale of a Moose And a Girl who must Confront a Monkey in Ancient India"	2006	8
3"Bright Encounters"	"A Fateful Yarn of a Lumberjack And a Feminist who must Conquer a Student in A Jet Boat"	2006	98
4"Academy Dinosaur"	"A Epic Drama of a Feminist And a Mad Scientist who must Battle a Teacher in The Canadian Rockies"	2006	1
5"Chamber Italian"	"A Fateful Reflection of a Moose And a Husband who must Overcome a Monkey in Nigeria"	2006	133

задача4
Запрос в pgAdmin4:
SELECT
    LOWER(REPLACE(first_name, 'll', 'pp')) AS first_name,
    LOWER(last_name) AS last_name
FROM customer
WHERE activebool = true
AND first_name = 'Kelly' OR first_name = 'Willie'
;
Рез-т:
"first_name"	"last_name"
"keppy"	"torres"
"wippie" "howell"
"wippie" "markham"
"keppy"	"knott"

задача5
Запрос в pgAdmin4:
SELECT
    SPLIT_PART(email, '@', 1) AS a,
    SPLIT_PART(email, '@', 2) AS b
FROM customer;
Рез-т на скриншоте 5

задача6
Запрос в pgAdmin4:
SELECT
    INITCAP(SPLIT_PART(email, '@', 1)) AS a,
    INITCAP(SPLIT_PART(email, '@', 2)) AS b
FROM customer;
Рез-т на скриншоте 6