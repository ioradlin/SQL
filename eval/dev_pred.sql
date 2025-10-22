SELECT COUNT(*) AS number_of_singers FROM singers;	concert_singer
SELECT COUNT(*) AS total_singers FROM singers;	concert_singer
SELECT name, country, age FROM singers ORDER BY age DESC;	concert_singer
SELECT name, country, age 
FROM singers 
ORDER BY age DESC;	concert_singer
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age, MAX(age) AS maximum_age
FROM singers
WHERE country = 'France';	concert_singer
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age, MAX(age) AS maximum_age
FROM singers
WHERE nationality = 'French';	concert_singer
SELECT song_name, release_year 
FROM songs 
WHERE singer_id = (SELECT singer_id FROM singers ORDER BY birth_date DESC LIMIT 1);	concert_singer
SELECT s.name, s.release_year
FROM songs s
JOIN singers si ON s.singer_id = si.id
WHERE si.birth_year = (SELECT MAX(birth_year) FROM singers);	concert_singer
SELECT DISTINCT country 
FROM singers 
WHERE age > 20;	concert_singer
SELECT DISTINCT country 
FROM singers 
WHERE age > 20;	concert_singer
SELECT country, COUNT(*) AS number_of_singers
FROM singers
GROUP BY country;	concert_singer
SELECT country, COUNT(*) AS singer_count
FROM singers
GROUP BY country;	concert_singer
SELECT song_name 
FROM concert_singer 
WHERE singer_id IN (
    SELECT singer_id 
    FROM concert_singer 
    WHERE age > (SELECT AVG(age) FROM concert_singer)
);	concert_singer
SELECT song_name 
FROM songs 
WHERE singer_id IN (
    SELECT singer_id 
    FROM singers 
    WHERE age > (SELECT AVG(age) FROM singers)
);	concert_singer
SELECT location, name 
FROM stadiums 
WHERE capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT location, name 
FROM stations 
WHERE capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT MAX(capacity) AS max_capacity, AVG(capacity) AS average_capacity FROM stadiums;	concert_singer
SELECT AVG(capacity) AS average_capacity, MAX(capacity) AS maximum_capacity FROM stadiums;	concert_singer
SELECT name, capacity 
FROM stadiums 
ORDER BY (SELECT AVG(attendance) FROM concerts WHERE concerts.stadium_id = stadiums.id) DESC 
LIMIT 1;	concert_singer
SELECT name, capacity 
FROM stadiums 
ORDER BY (SELECT AVG(attendance) FROM concerts WHERE concerts.stadium_id = stadiums.id) DESC 
LIMIT 1;	concert_singer
SELECT COUNT(*) 
FROM concerts 
WHERE year IN (2014, 2015);	concert_singer
SELECT COUNT(*) 
FROM concerts 
WHERE year IN (2014, 2015);	concert_singer
SELECT stadium_name, COUNT(*) AS number_of_concerts
FROM concerts
GROUP BY stadium_name;	concert_singer
SELECT stadium, COUNT(*) AS concert_count
FROM concerts
GROUP BY stadium;	concert_singer
SELECT stadium_name, capacity
FROM concerts
WHERE year >= 2014
GROUP BY stadium_name, capacity
ORDER BY COUNT(*) DESC
LIMIT 1;	concert_singer
SELECT stadium_name, capacity 
FROM concerts 
WHERE concert_date > '2013-01-01' 
GROUP BY stadium_name, capacity 
ORDER BY COUNT(*) DESC 
LIMIT 1;	concert_singer
SELECT year, COUNT(*) AS concert_count
FROM concerts
GROUP BY year
ORDER BY concert_count DESC
LIMIT 1;	concert_singer
SELECT year, COUNT(*) AS concert_count
FROM concerts
GROUP BY year
ORDER BY concert_count DESC
LIMIT 1;	concert_singer
SELECT name FROM stadiums WHERE id NOT IN (SELECT DISTINCT stadium_id FROM concerts);	concert_singer
SELECT name FROM stadiums WHERE id NOT IN (SELECT DISTINCT stadium_id FROM concerts);	concert_singer
