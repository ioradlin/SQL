SELECT COUNT(*) AS number_of_singers FROM singers;	concert_singer
SELECT COUNT(*) AS total_singers FROM singers;	concert_singer
SELECT name, country, age FROM singers ORDER BY age DESC;	concert_singer
SELECT name, country, age  FROM singers  ORDER BY age DESC;	concert_singer
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age, MAX(age) AS maximum_age FROM singers WHERE country = 'France';	concert_singer
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age, MAX(age) AS maximum_age FROM singers WHERE nationality = 'French';	concert_singer
SELECT song_name, release_year  FROM songs  WHERE singer_id = (SELECT id FROM singers ORDER BY birth_date DESC LIMIT 1);	concert_singer
SELECT s.name, s.release_year FROM songs s JOIN singers si ON s.singer_id = si.id WHERE si.birth_year = (SELECT MAX(birth_year) FROM singers);	concert_singer
SELECT DISTINCT country  FROM singers  WHERE age > 20;	concert_singer
SELECT DISTINCT country  FROM singers  WHERE age > 20;	concert_singer
SELECT country, COUNT(*) AS number_of_singers FROM singers GROUP BY country;	concert_singer
SELECT country, COUNT(*) AS singer_count FROM singers GROUP BY country;	concert_singer
SELECT song_name  FROM concert_singer  WHERE singer_age > (SELECT AVG(singer_age) FROM concert_singer);	concert_singer
SELECT song_name  FROM concert_singer  WHERE singer_id IN (     SELECT singer_id      FROM concert_singer      WHERE age > (SELECT AVG(age) FROM concert_singer) );	concert_singer
SELECT location, name  FROM stadiums  WHERE capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT location, name  FROM stations  WHERE capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT MAX(capacity) AS max_capacity, AVG(capacity) AS average_capacity FROM stadiums;	concert_singer
SELECT AVG(capacity) AS average_capacity, MAX(capacity) AS maximum_capacity FROM stadiums;	concert_singer
SELECT name, capacity  FROM stadiums  ORDER BY (SELECT AVG(attendance) FROM concerts WHERE concerts.stadium_id = stadiums.id) DESC  LIMIT 1;	concert_singer
SELECT name, capacity  FROM stadiums  ORDER BY (SELECT AVG(attendance) FROM concerts WHERE concerts.stadium_id = stadiums.id) DESC  LIMIT 1;	concert_singer
SELECT COUNT(*)  FROM concerts  WHERE year IN (2014, 2015);	concert_singer
SELECT COUNT(*)  FROM concerts  WHERE YEAR(concert_date) IN (2014, 2015);	concert_singer
SELECT stadium_name, COUNT(*) AS number_of_concerts FROM concerts GROUP BY stadium_name;	concert_singer
SELECT stadium, COUNT(*) AS concert_count FROM concerts GROUP BY stadium;	concert_singer
SELECT stadium_name, capacity FROM concerts WHERE year >= 2014 GROUP BY stadium_name, capacity ORDER BY COUNT(*) DESC LIMIT 1;	concert_singer
SELECT stadium_name, capacity  FROM concerts  WHERE concert_date > '2013-01-01'  GROUP BY stadium_name, capacity  ORDER BY COUNT(*) DESC  LIMIT 1;	concert_singer
SELECT year, COUNT(*) AS concert_count FROM concerts GROUP BY year ORDER BY concert_count DESC LIMIT 1;	concert_singer
SELECT year, COUNT(*) AS concert_count FROM concerts GROUP BY year ORDER BY concert_count DESC LIMIT 1;	concert_singer
SELECT name FROM stadiums WHERE id NOT IN (SELECT DISTINCT stadium_id FROM concerts);	concert_singer
SELECT name FROM stadiums WHERE id NOT IN (SELECT DISTINCT stadium_id FROM concerts);	concert_singer
SELECT DISTINCT country FROM singers WHERE age > 40    OR age < 30;	concert_singer
SELECT stadium_name  FROM stadiums  WHERE stadium_id NOT IN (SELECT stadium_id FROM concerts WHERE year = 2014);	concert_singer
SELECT stadium_name  FROM stadiums  WHERE stadium_id NOT IN (     SELECT DISTINCT stadium_id      FROM concerts      WHERE YEAR(concert_date) = 2014 );	concert_singer
SELECT c.name, c.theme, COUNT(s.id) AS number_of_singers FROM concerts c LEFT JOIN singers s ON c.id = s.concert_id GROUP BY c.name, c.theme;	concert_singer
SELECT concert_name, theme, COUNT(singer_id) AS number_of_singers FROM concerts JOIN concert_singers ON concerts.id = concert_singers.concert_id GROUP BY concert_name, theme;	concert_singer
SELECT singer_name, COUNT(concert_id) AS number_of_concerts FROM concerts GROUP BY singer_name;	concert_singer
SELECT singer_name, COUNT(concert_id) AS number_of_concerts FROM concerts GROUP BY singer_name;	concert_singer
SELECT singer_name  FROM concerts  WHERE concert_year = 2014;	concert_singer
SELECT singer_name  FROM concerts  WHERE concert_year = 2014;	concert_singer
SELECT singer.name, singer.nation  FROM singer  JOIN song ON singer.id = song.singer_id  WHERE song.name LIKE '%Hey%';	concert_singer
SELECT DISTINCT s.name, s.country_of_origin FROM singers s JOIN songs so ON s.id = so.singer_id WHERE so.title LIKE '%Hey%';	concert_singer
SELECT DISTINCT s.name, s.location FROM stadiums s JOIN concerts c ON s.id = c.stadium_id WHERE c.year IN (2014, 2015) GROUP BY s.name, s.location HAVING COUNT(DISTINCT c.year) = 2;	concert_singer
SELECT DISTINCT s.name, s.location FROM stadiums s JOIN concerts c ON s.id = c.stadium_id WHERE c.year IN (2014, 2015) GROUP BY s.name, s.location HAVING COUNT(DISTINCT c.year) = 2;	concert_singer
SELECT COUNT(*)  FROM concerts  WHERE stadium_id = (SELECT id FROM stadiums ORDER BY capacity DESC LIMIT 1);	concert_singer
SELECT COUNT(*) AS number_of_concerts FROM concerts WHERE stadium_id = (     SELECT id     FROM stadiums     ORDER BY capacity DESC     LIMIT 1 );	concert_singer
SELECT COUNT(*) FROM pets WHERE weight > 10;	pets_1
SELECT COUNT(*) FROM pets WHERE weight > 10;	pets_1
SELECT weight  FROM pets  WHERE type = 'dog'  ORDER BY age ASC  LIMIT 1;	pets_1
SELECT weight  FROM pets  WHERE species = 'dog'  ORDER BY age ASC  LIMIT 1;	pets_1
SELECT pet_type, MAX(weight) AS max_weight FROM pets GROUP BY pet_type;	pets_1
SELECT type, MAX(weight) AS max_weight FROM pets GROUP BY type;	pets_1
SELECT COUNT(*) AS number_of_pets FROM pets WHERE owner_id IN (SELECT id FROM students WHERE age > 20);	pets_1
SELECT COUNT(*)  FROM pets  WHERE owner_id IN (SELECT id FROM students WHERE age > 20);	pets_1
SELECT COUNT(*)  FROM pets  WHERE type = 'dog' AND owner_sex = 'F';	pets_1
SELECT COUNT(*)  FROM pets  WHERE type = 'dog' AND owner_gender = 'female' AND owner_type = 'student';	pets_1
SELECT COUNT(DISTINCT type) AS distinct_pet_types FROM pets;	pets_1
SELECT COUNT(DISTINCT pet_type) AS different_pet_types FROM pets;	pets_1
SELECT first_name  FROM students  WHERE pet_type IN ('cat', 'dog');	pets_1
SELECT DISTINCT first_name  FROM students  WHERE pet_type IN ('cat', 'dog');	pets_1
SELECT s.first_name FROM students s JOIN pets p ON s.student_id = p.student_id WHERE p.pet_type IN ('cat', 'dog') GROUP BY s.first_name HAVING COUNT(DISTINCT p.pet_type) = 2;	pets_1
SELECT DISTINCT s.first_name FROM students s JOIN pets p ON s.student_id = p.student_id WHERE p.animal_type IN ('cat', 'dog') GROUP BY s.student_id HAVING COUNT(DISTINCT p.animal_type) = 2;	pets_1
SELECT major, age  FROM students  WHERE student_id NOT IN (SELECT student_id FROM pets WHERE pet_type = 'cat');	pets_1
SELECT major, age  FROM students  WHERE student_id NOT IN (SELECT student_id FROM pets WHERE pet_type = 'cat');	pets_1
SELECT id FROM students WHERE id NOT IN (SELECT student_id FROM pets WHERE pet_type = 'cat');	pets_1
SELECT student_id  FROM students  WHERE student_id NOT IN (SELECT student_id FROM pets WHERE pet_type = 'cat');	pets_1
SELECT s.first_name, s.age FROM students s JOIN pets p ON s.student_id = p.student_id WHERE p.pet_type = 'dog' AND s.student_id NOT IN (     SELECT student_id     FROM pets     WHERE pet_type = 'cat' );	pets_1
SELECT DISTINCT s.first_name FROM students s JOIN pets p ON s.student_id = p.student_id WHERE p.type = 'dog' AND s.student_id NOT IN (     SELECT student_id     FROM pets     WHERE type = 'cat' );	pets_1
SELECT type, weight  FROM pets  ORDER BY age ASC  LIMIT 1;	pets_1
SELECT type, weight  FROM pets  ORDER BY age ASC  LIMIT 1;	pets_1
SELECT id, weight FROM pets WHERE age > 1;	pets_1
SELECT id, weight FROM pets WHERE age > 1;	pets_1
SELECT pet_type, AVG(age) AS average_age, MAX(age) AS maximum_age FROM pets GROUP BY pet_type;	pets_1
SELECT pet_type, AVG(age) AS average_age, MAX(age) AS maximum_age FROM pets GROUP BY pet_type;	pets_1
SELECT pet_type, AVG(weight) AS average_weight FROM pets GROUP BY pet_type;	pets_1
SELECT pet_type, AVG(weight) AS average_weight FROM pets GROUP BY pet_type;	pets_1
SELECT first_name, age  FROM students  WHERE student_id IN (SELECT student_id FROM pets);	pets_1
SELECT DISTINCT first_name, age  FROM students  WHERE student_id IN (SELECT student_id FROM pets);	pets_1
SELECT pet_id  FROM pets  WHERE owner_id IN (SELECT id FROM students WHERE last_name = 'Smith');	pets_1
SELECT pet_id FROM pets WHERE owner_id IN (SELECT id FROM students WHERE last_name = 'Smith');	pets_1
SELECT student_id, COUNT(pet_id) AS number_of_pets FROM pets WHERE pet_id IS NOT NULL GROUP BY student_id;	pets_1
SELECT student_id, COUNT(pet_id) AS pet_count FROM pets WHERE pet_owner = TRUE GROUP BY student_id;	pets_1
SELECT s.first_name, s.gender FROM students s JOIN pets p ON s.student_id = p.student_id GROUP BY s.student_id HAVING COUNT(p.pet_id) > 1;	pets_1
SELECT first_name, gender  FROM students  WHERE student_id IN (     SELECT student_id      FROM pets      GROUP BY student_id      HAVING COUNT(*) > 1 );	pets_1
SELECT s.last_name  FROM students s  JOIN pets p ON s.student_id = p.student_id  WHERE p.type = 'cat' AND p.age = 3;	pets_1
SELECT s.last_name  FROM students s  JOIN pets p ON s.student_id = p.owner_id  WHERE p.type = 'cat' AND p.age = 3;	pets_1
SELECT AVG(age) AS average_age FROM students WHERE student_id NOT IN (SELECT student_id FROM pets);	pets_1
SELECT AVG(age) AS average_age FROM students WHERE student_id NOT IN (SELECT student_id FROM pets);	pets_1
SELECT COUNT(DISTINCT continent) AS number_of_continents FROM cars;	car_1
SELECT COUNT(DISTINCT continent) AS number_of_continents FROM cars;	car_1
SELECT continent_id, continent_name, COUNT(country_id) AS number_of_countries FROM countries GROUP BY continent_id, continent_name;	car_1
SELECT continent.id, continent.name, COUNT(country.id) AS country_count FROM continent LEFT JOIN country ON continent.id = country.continent_id GROUP BY continent.id, continent.name;	car_1
SELECT COUNT(DISTINCT country) AS country_count FROM cars;	car_1
SELECT COUNT(DISTINCT country) AS total_countries FROM countries;	car_1
SELECT maker.full_name, maker.id, COUNT(model.id) AS model_count FROM maker JOIN model ON maker.id = model.maker_id GROUP BY maker.full_name, maker.id;	car_1
SELECT maker_id, maker_name, COUNT(model_id) AS model_count FROM car_makers JOIN car_models ON car_makers.maker_id = car_models.maker_id GROUP BY maker_id, maker_name;	car_1
SELECT model FROM cars ORDER BY horsepower ASC LIMIT 1;	car_1
SELECT model FROM cars ORDER BY horsepower ASC LIMIT 1;	car_1
SELECT model  FROM cars  WHERE weight < (SELECT AVG(weight) FROM cars);	car_1
SELECT model  FROM cars  WHERE weight < (SELECT AVG(weight) FROM cars);	car_1
SELECT DISTINCT maker_name  FROM cars  WHERE production_year = 1970;	car_1
SELECT DISTINCT maker_name  FROM cars  WHERE production_year = 1970;	car_1
SELECT make, production_time  FROM cars  WHERE production_year = (SELECT MIN(production_year) FROM cars);	car_1
SELECT maker, year FROM cars WHERE year = (SELECT MIN(year) FROM cars);	car_1
SELECT DISTINCT model  FROM cars  WHERE production_year > 1980;	car_1
SELECT DISTINCT model FROM cars WHERE production_year > 1980;	car_1
SELECT continent, COUNT(DISTINCT maker) AS maker_count FROM cars GROUP BY continent;	car_1
SELECT continent, COUNT(car_maker_id) AS car_maker_count FROM car_makers GROUP BY continent;	car_1
SELECT country_name FROM car_makers GROUP BY country_name ORDER BY COUNT(*) DESC LIMIT 1;	car_1
SELECT country  FROM car_makers  GROUP BY country  ORDER BY COUNT(*) DESC  LIMIT 1;	car_1
SELECT maker_full_name, COUNT(car_model) AS model_count FROM car_models GROUP BY maker_full_name;	car_1
SELECT maker.id, maker.full_name, COUNT(car_model.id) AS number_of_models FROM maker JOIN car_model ON maker.id = car_model.maker_id GROUP BY maker.id, maker.full_name;	car_1
SELECT accelerate  FROM cars  WHERE make = 'amc' AND model = 'hornet sportabout' AND type = 'sw';	car_1
SELECT acceleration  FROM cars  WHERE model = 'AMC Hornet Sportabout (SW)';	car_1
SELECT COUNT(DISTINCT maker) AS number_of_car_makers FROM cars WHERE country = 'France';	car_1
SELECT COUNT(DISTINCT maker) AS number_of_makers FROM cars WHERE country = 'France';	car_1
SELECT COUNT(DISTINCT model) AS number_of_models FROM cars WHERE production_country = 'USA';	car_1
SELECT COUNT(DISTINCT model) AS car_model_count FROM cars WHERE country = 'United States';	car_1
SELECT AVG(mpg) AS average_mpg FROM cars WHERE cylinders = 4;	car_1
SELECT AVG(miles_per_gallon) AS average_mpg FROM cars WHERE cylinders = 4;	car_1
SELECT MIN(weight)  FROM cars  WHERE cylinders = 8 AND year = 1974;	car_1
SELECT MIN(weight)  FROM cars  WHERE cylinders = 8 AND production_year = 1974;	car_1
SELECT maker, model FROM cars;	car_1
SELECT maker, model FROM cars;	car_1
SELECT DISTINCT country_name, country_id  FROM car_makers  WHERE country_id IS NOT NULL;	car_1
SELECT DISTINCT countries.id, countries.name FROM countries JOIN car_makers ON countries.id = car_makers.country_id;	car_1
SELECT COUNT(*) FROM cars WHERE horsepower > 150;	car_1
SELECT COUNT(*) FROM cars WHERE horsepower > 150;	car_1
SELECT YEAR, AVG(WEIGHT) AS AVERAGE_WEIGHT FROM cars GROUP BY YEAR;	car_1
SELECT year, AVG(weight) AS average_weight FROM car_1 GROUP BY year;	car_1
SELECT country FROM car_manufacturers WHERE continent = 'Europe' GROUP BY country HAVING COUNT(manufacturer_id) >= 3;	car_1
SELECT country_name  FROM manufacturers  WHERE continent = 'Europe'  GROUP BY country_name  HAVING COUNT(manufacturer_id) >= 3;	car_1
SELECT MAX(horsepower) AS max_horsepower, make  FROM car_models  WHERE cylinders = 3  GROUP BY make;	car_1
SELECT make, MAX(horsepower) AS max_horsepower FROM cars WHERE cylinders = 3 GROUP BY make ORDER BY max_horsepower DESC LIMIT 1;	car_1
SELECT model  FROM cars  ORDER BY miles_per_gallon DESC  LIMIT 1;	car_1
SELECT model  FROM cars  ORDER BY mpg DESC  LIMIT 1;	car_1
SELECT AVG(horsepower) AS average_horsepower FROM cars WHERE year < 1980;	car_1
SELECT AVG(horsepower) AS average_horsepower FROM cars WHERE production_year < 1980;	car_1
SELECT AVG(edispl) AS average_edispl FROM cars WHERE model = 'volvo';	car_1
SELECT AVG(edispl) AS average_edispl FROM cars WHERE make = 'Volvo';	car_1
SELECT cylinders, MAX(accelerate) AS max_accelerate FROM car GROUP BY cylinders;	car_1
SELECT cylinders, MAX(accelerate) AS max_accelerate FROM cars GROUP BY cylinders;	car_1
SELECT model, COUNT(make) AS version_count FROM cars GROUP BY model ORDER BY version_count DESC LIMIT 1;	car_1
SELECT model, COUNT(DISTINCT version) AS version_count FROM cars GROUP BY model ORDER BY version_count DESC LIMIT 1;	car_1
SELECT COUNT(*) FROM cars WHERE cylinders > 4;	car_1
SELECT COUNT(*) FROM cars WHERE cylinders > 4;	car_1
SELECT COUNT(*) FROM cars WHERE production_year = 1980;	car_1
SELECT COUNT(*) FROM cars WHERE year = 1980;	car_1
SELECT COUNT(*)  FROM car_models  WHERE maker_id = (SELECT id FROM makers WHERE full_name = 'American Motor Company');	car_1
SELECT COUNT(*)  FROM car_models  WHERE car_maker = 'American Motor Company';	car_1
SELECT maker_name, maker_id  FROM car_makers  WHERE (SELECT COUNT(*) FROM car_models WHERE car_models.maker_id = car_makers.maker_id) > 3;	car_1
SELECT maker_name, maker_id  FROM makers  WHERE (SELECT COUNT(*) FROM models WHERE models.maker_id = makers.maker_id) > 3;	car_1
SELECT DISTINCT model  FROM cars  WHERE maker = 'General Motors' OR weight > 3500;	car_1
SELECT DISTINCT model  FROM cars  WHERE car_maker = 'General Motors' OR weight > 3500;	car_1
SELECT DISTINCT year FROM cars WHERE weight >= 3000 AND weight <= 4000;	car_1
SELECT DISTINCT year FROM cars WHERE (weight < 4000) OR (weight > 3000) GROUP BY year HAVING COUNT(CASE WHEN weight < 4000 THEN 1 END) > 0    AND COUNT(CASE WHEN weight > 3000 THEN 1 END) > 0;	car_1
SELECT horsepower  FROM cars  ORDER BY accelerate DESC  LIMIT 1;	car_1
SELECT horsepower  FROM cars  ORDER BY accelerate DESC  LIMIT 1;	car_1
SELECT cylinders  FROM cars  WHERE model = 'volvo'  ORDER BY accelerate ASC  LIMIT 1;	car_1
SELECT cylinders  FROM car  WHERE model = 'Volvo'  ORDER BY accelerate ASC  LIMIT 1;	car_1
SELECT COUNT(*)  FROM cars  WHERE accelerate > (SELECT MAX(horsepower) FROM cars);	car_1
SELECT COUNT(*)  FROM cars  WHERE accelerate > (SELECT MAX(accelerate) FROM cars WHERE horsepower = (SELECT MAX(horsepower) FROM cars));	car_1
SELECT COUNT(DISTINCT country) AS country_count FROM car_makers GROUP BY country HAVING COUNT(*) > 2;	car_1
SELECT COUNT(DISTINCT country)  FROM car_makers  GROUP BY country  HAVING COUNT(*) > 2;	car_1
SELECT COUNT(*) FROM cars WHERE cylinders > 6;	car_1
SELECT COUNT(*) FROM cars WHERE cylinders > 6;	car_1
SELECT model, horsepower  FROM cars  WHERE cylinders = 4  ORDER BY horsepower DESC  LIMIT 1;	car_1
SELECT model FROM cars WHERE cylinders = 4 ORDER BY horsepower DESC LIMIT 1;	car_1
SELECT makeid, makename  FROM cars  WHERE horsepower > (SELECT MIN(horsepower) FROM cars)  AND cylinders <= 3;	car_1
SELECT make_id, name  FROM cars  WHERE horsepower < (SELECT MIN(horsepower) FROM cars)  AND cylinders < 4;	car_1
SELECT MAX(miles_per_gallon)  FROM cars  WHERE cylinders = 8 OR year < 1980;	car_1
SELECT MAX(mpg)  FROM cars  WHERE cylinders = 8 OR year < 1980;	car_1
SELECT model  FROM cars  WHERE weight < 3500 AND manufacturer != 'Ford Motor Company';	car_1
SELECT model  FROM cars  WHERE weight < 3500 AND manufacturer != 'Ford Motor Company';	car_1
SELECT country_name  FROM countries  WHERE country_id NOT IN (SELECT DISTINCT country_id FROM car_makers);	car_1
SELECT country_name  FROM countries  WHERE country_id NOT IN (SELECT DISTINCT country_id FROM car_makers);	car_1
SELECT id, maker FROM car_makers WHERE id IN (     SELECT maker_id     FROM car_models     GROUP BY maker_id     HAVING COUNT(model_id) >= 2 ) AND (SELECT COUNT(DISTINCT id) FROM car_makers) > 3;	car_1
SELECT maker_id, maker FROM car_makers WHERE (SELECT COUNT(DISTINCT model_id) FROM car_models WHERE car_models.maker_id = car_makers.maker_id) >= 2 AND (SELECT COUNT(*) FROM cars WHERE cars.maker_id = car_makers.maker_id) > 3;	car_1
SELECT id, name  FROM countries  WHERE (SELECT COUNT(*) FROM car_makers WHERE countries.id = car_makers.country_id) > 3     OR id IN (SELECT country_id FROM car_models WHERE model = 'fiat');	car_1
SELECT id, name  FROM countries  WHERE (SELECT COUNT(*) FROM car_makers WHERE countries.id = car_makers.country_id) > 3     OR id IN (SELECT country_id FROM car_models WHERE model = 'fiat');	car_1
SELECT country  FROM airlines  WHERE name = 'JetBlue Airways';	flight_2
SELECT country  FROM airlines  WHERE name = 'Jetblue Airways';	flight_2
SELECT abbreviation FROM airlines WHERE name = 'JetBlue Airways';	flight_2
SELECT abbreviation FROM airlines WHERE name = 'Jetblue Airways';	flight_2
SELECT airline_name, airline_abbreviation  FROM airlines  WHERE country = 'USA';	flight_2
SELECT airline_name, airline_abbreviation  FROM airlines  WHERE country = 'USA';	flight_2
SELECT airport_code, airport_name  FROM airports  WHERE city = 'Anthony';	flight_2
SELECT airport_code, airport_name  FROM airports  WHERE city = 'Anthony';	flight_2
SELECT COUNT(DISTINCT airline) AS number_of_airlines FROM flights;	flight_2
SELECT COUNT(DISTINCT airline_id) AS total_airlines FROM airlines;	flight_2
SELECT COUNT(DISTINCT airport_id) AS total_airports FROM airports;	flight_2
SELECT COUNT(*) AS number_of_airports FROM airports;	flight_2
SELECT COUNT(*) AS total_flights FROM flights;	flight_2
SELECT COUNT(*) AS number_of_flights FROM flights;	flight_2
SELECT airline_name FROM airlines WHERE abbreviation = 'UAL';	flight_2
SELECT airline_name FROM airlines WHERE abbreviation = 'UAL';	flight_2
SELECT COUNT(DISTINCT airline_name)  FROM airlines  WHERE country = 'USA';	flight_2
SELECT COUNT(DISTINCT airline) AS number_of_airlines FROM flights WHERE country = 'USA';	flight_2
SELECT city, country FROM airports WHERE name = 'Alton';	flight_2
SELECT city, country FROM airports WHERE name = 'Alton';	flight_2
SELECT airport_name FROM airports WHERE airport_code = 'AKO';	flight_2
SELECT airport_name FROM airports WHERE airport_code = 'AKO';	flight_2
SELECT airport_name  FROM airports  WHERE city = 'Aberdeen';	flight_2
SELECT airport_name FROM airports WHERE city = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_airport = 'APG';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_airport = 'APG';	flight_2
SELECT COUNT(*) FROM flights WHERE destination = 'ATO';	flight_2
SELECT COUNT(*) AS flight_count FROM flights WHERE destination = 'ATO';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_city = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_city = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE destination = 'Aberdeen';	flight_2
SELECT COUNT(*) AS number_of_flights FROM flights WHERE destination = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_city = 'Aberdeen' AND destination_city = 'Ashley';	flight_2
SELECT COUNT(*)  FROM flights  WHERE departure_city = 'Aberdeen' AND arrival_city = 'Ashley';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'JetBlue Airways';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'Jetblue Airways';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND destination_airport = 'ASY';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND arrival_airport = 'ASY';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND departure_airport = 'AHD';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND departure_airport = 'AHD';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND destination_city = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE airline = 'United Airlines' AND arrival_city = 'Aberdeen';	flight_2
SELECT arrival_city, COUNT(*) AS number_of_arriving_flights FROM flights GROUP BY arrival_city ORDER BY number_of_arriving_flights DESC LIMIT 1;	flight_2
SELECT destination_city, COUNT(*) AS frequency FROM flights GROUP BY destination_city ORDER BY frequency DESC LIMIT 1;	flight_2
SELECT departure_city, COUNT(*) AS number_of_departing_flights FROM flights GROUP BY departure_city ORDER BY number_of_departing_flights DESC LIMIT 1;	flight_2
SELECT source_city, COUNT(*) AS frequency FROM flights GROUP BY source_city ORDER BY frequency DESC LIMIT 1;	flight_2
SELECT airport_code FROM flights GROUP BY airport_code ORDER BY COUNT(*) DESC LIMIT 1;	flight_2
SELECT airport_code  FROM flights  GROUP BY airport_code  ORDER BY COUNT(*) DESC  LIMIT 1;	flight_2
SELECT airport_code  FROM flights  GROUP BY airport_code  ORDER BY COUNT(*) ASC  LIMIT 1;	flight_2
SELECT airport_code  FROM flights  GROUP BY airport_code  ORDER BY COUNT(*) ASC  LIMIT 1;	flight_2
SELECT airline, COUNT(*) AS flight_count FROM flights GROUP BY airline ORDER BY flight_count DESC LIMIT 1;	flight_2
SELECT airline, COUNT(*) AS flight_count FROM flights GROUP BY airline ORDER BY flight_count DESC LIMIT 1;	flight_2
SELECT abbreviation, country  FROM airlines  WHERE id = (SELECT airline_id              FROM flights              GROUP BY airline_id              ORDER BY COUNT(*) ASC              LIMIT 1);	flight_2
SELECT airline_abbreviation, country FROM airlines WHERE airline_id = (     SELECT airline_id     FROM flights     GROUP BY airline_id     ORDER BY COUNT(*) ASC     LIMIT 1 );	flight_2
SELECT DISTINCT airline FROM flights WHERE departure_airport = 'AHD';	flight_2
SELECT DISTINCT airline FROM flights WHERE source_airport = 'AHD';	flight_2
SELECT DISTINCT airline FROM flights WHERE arrival_airport = 'AHD';	flight_2
SELECT DISTINCT airline FROM flights WHERE destination_airport = 'AHD';	flight_2
SELECT DISTINCT airline FROM flights WHERE airport IN ('APG', 'CVO') GROUP BY airline HAVING COUNT(DISTINCT airport) = 2;	flight_2
SELECT DISTINCT airline FROM flights WHERE departure_airport IN ('APG', 'CVO') GROUP BY airline HAVING COUNT(DISTINCT departure_airport) = 2;	flight_2
SELECT DISTINCT airline FROM flights WHERE airport = 'CVO' AND airline NOT IN (     SELECT DISTINCT airline     FROM flights     WHERE airport = 'APG' );	flight_2
SELECT DISTINCT airline FROM flights WHERE departure_airport = 'CVO'  AND airline NOT IN (     SELECT DISTINCT airline     FROM flights     WHERE departure_airport = 'APG' );	flight_2
SELECT airline FROM flights GROUP BY airline HAVING COUNT(*) >= 10;	flight_2
SELECT airline FROM flights GROUP BY airline HAVING COUNT(*) >= 10;	flight_2
SELECT airline_name  FROM flights  GROUP BY airline_name  HAVING COUNT(flight_id) < 200;	flight_2
SELECT airline_name  FROM flights  GROUP BY airline_name  HAVING COUNT(*) < 200;	flight_2
SELECT flight_number  FROM flights  WHERE airline = 'United Airlines';	flight_2
SELECT flight_number  FROM flights  WHERE airline = 'United Airlines';	flight_2
SELECT flight_number  FROM flights  WHERE departure_airport = 'APG';	flight_2
SELECT flight_number  FROM flights  WHERE departure_airport = 'APG';	flight_2
SELECT flight_number  FROM flights  WHERE arrival_airport = 'APG';	flight_2
SELECT flight_number  FROM flights  WHERE destination = 'APG' AND status = 'landed';	flight_2
SELECT flight_number  FROM flights  WHERE departure_city = 'Aberdeen';	flight_2
SELECT flight_number FROM flights WHERE departure_city = 'Aberdeen';	flight_2
SELECT flight_number  FROM flights  WHERE arrival_city = 'Aberdeen';	flight_2
SELECT flight_number  FROM flights  WHERE destination = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights  WHERE landing_city IN ('Aberdeen', 'Abilene');	flight_2
SELECT COUNT(*)  FROM flights  WHERE destination IN ('Aberdeen', 'Abilene');	flight_2
SELECT airport_name  FROM airports  WHERE airport_id NOT IN (     SELECT DISTINCT airport_id      FROM flights );	flight_2
SELECT airport_name  FROM airports  WHERE airport_id NOT IN (     SELECT DISTINCT departure_airport_id FROM flights     UNION      SELECT DISTINCT arrival_airport_id FROM flights );	flight_2
SELECT COUNT(*) AS total_employees FROM employees;	employee_hire_evaluation
SELECT COUNT(*) AS employee_count FROM employees;	employee_hire_evaluation
SELECT name FROM employees ORDER BY age ASC;	employee_hire_evaluation
SELECT name FROM employees ORDER BY age ASC;	employee_hire_evaluation
SELECT city, COUNT(*) AS number_of_employees FROM employees GROUP BY city;	employee_hire_evaluation
SELECT city, COUNT(*) AS employee_count FROM employees GROUP BY city;	employee_hire_evaluation
SELECT city FROM employees WHERE age < 30 GROUP BY city HAVING COUNT(*) > 1;	employee_hire_evaluation
SELECT city FROM employees WHERE age < 30 GROUP BY city HAVING COUNT(*) > 1;	employee_hire_evaluation
SELECT location, COUNT(*) AS number_of_shops FROM shops GROUP BY location;	employee_hire_evaluation
SELECT location, COUNT(*) AS shop_count FROM shops GROUP BY location;	employee_hire_evaluation
SELECT m.name AS manager_name, s.district FROM shops s JOIN managers m ON s.manager_id = m.id WHERE s.product_count = (     SELECT MAX(product_count)     FROM shops );	employee_hire_evaluation
SELECT m.name AS manager_name, s.district FROM shops s JOIN managers m ON s.manager_id = m.id WHERE s.id = (     SELECT shop_id     FROM products     GROUP BY shop_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	employee_hire_evaluation
SELECT MIN(product_count) AS minimum_products, MAX(product_count) AS maximum_products FROM stores;	employee_hire_evaluation
SELECT MIN(product_count) AS minimum_products, MAX(product_count) AS maximum_products FROM (SELECT shop_id, COUNT(product_id) AS product_count       FROM products       GROUP BY shop_id) AS shop_product_counts;	employee_hire_evaluation
SELECT name, location, district  FROM shops  ORDER BY number_of_products DESC;	employee_hire_evaluation
SELECT name, location, district FROM shops ORDER BY number_of_products DESC;	employee_hire_evaluation
SELECT store_name  FROM stores  WHERE number_of_products > (SELECT AVG(number_of_products) FROM stores);	employee_hire_evaluation
SELECT shop_name FROM shops WHERE number_of_products > (SELECT AVG(number_of_products) FROM shops);	employee_hire_evaluation
SELECT employee_name FROM employee_evaluations GROUP BY employee_name ORDER BY COUNT(award_id) DESC LIMIT 1;	employee_hire_evaluation
SELECT employee_name FROM employee_evaluations GROUP BY employee_name ORDER BY COUNT(award) DESC LIMIT 1;	employee_hire_evaluation
SELECT employee_name  FROM employee_hire_evaluation  ORDER BY one_time_bonus DESC  LIMIT 1;	employee_hire_evaluation
SELECT employee_name  FROM employees  ORDER BY bonus DESC  LIMIT 1;	employee_hire_evaluation
SELECT e.name  FROM employees e  LEFT JOIN awards a ON e.id = a.employee_id  WHERE a.id IS NULL;	employee_hire_evaluation
SELECT e.name  FROM employees e  LEFT JOIN evaluations ev ON e.id = ev.employee_id  WHERE ev.id IS NULL;	employee_hire_evaluation
SELECT shop_name FROM employee_hire_evaluation GROUP BY shop_name ORDER BY COUNT(employee_id) DESC LIMIT 1;	employee_hire_evaluation
SELECT shop_name FROM employees GROUP BY shop_name ORDER BY COUNT(*) DESC LIMIT 1;	employee_hire_evaluation
SELECT shop_name  FROM shops  WHERE shop_id NOT IN (SELECT DISTINCT shop_id FROM employees);	employee_hire_evaluation
SELECT shop_name  FROM shops  WHERE shop_id NOT IN (SELECT DISTINCT shop_id FROM employees);	employee_hire_evaluation
SELECT shop_name, COUNT(*) AS number_of_employees_hired FROM employees GROUP BY shop_name;	employee_hire_evaluation
SELECT shop_name, COUNT(employee_id) AS number_of_employees FROM employees GROUP BY shop_name;	employee_hire_evaluation
SELECT SUM(bonus) AS total_bonus FROM evaluations;	employee_hire_evaluation
SELECT SUM(bonus) AS total_bonus FROM evaluations;	employee_hire_evaluation
SELECT * FROM hiring;	employee_hire_evaluation
SELECT * FROM hiring;	employee_hire_evaluation
SELECT district FROM stores WHERE products < 3000 GROUP BY district HAVING COUNT(*) > 0 INTERSECT SELECT district FROM stores WHERE products > 10000 GROUP BY district HAVING COUNT(*) > 0;	employee_hire_evaluation
SELECT DISTINCT district FROM shops WHERE products < 3000 INTERSECT SELECT DISTINCT district FROM shops WHERE products > 10000;	employee_hire_evaluation
SELECT COUNT(DISTINCT store_location) AS different_store_locations FROM employees;	employee_hire_evaluation
SELECT COUNT(DISTINCT store_location) FROM employees;	employee_hire_evaluation
SELECT COUNT(*) AS document_count FROM documents;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS document_count FROM documents;	cre_Doc_Template_Mgt
SELECT document_id, document_name, document_description  FROM documents;	cre_Doc_Template_Mgt
SELECT id, name, description FROM documents;	cre_Doc_Template_Mgt
SELECT document_name, template_id  FROM documents  WHERE description LIKE '%w%';	cre_Doc_Template_Mgt
SELECT template_id, name  FROM documents  WHERE description LIKE '%w%';	cre_Doc_Template_Mgt
SELECT document_id, template_id, description  FROM documents  WHERE document_name = 'Robbin CV';	cre_Doc_Template_Mgt
SELECT document_id, template_id, description  FROM documents  WHERE document_name = 'Robbin CV';	cre_Doc_Template_Mgt
SELECT COUNT(DISTINCT template_id) AS different_templates_count FROM document_templates;	cre_Doc_Template_Mgt
SELECT COUNT(DISTINCT template_id) AS different_template_count FROM document_templates;	cre_Doc_Template_Mgt
SELECT COUNT(*)  FROM documents  WHERE template_type_code = 'PPT';	cre_Doc_Template_Mgt
SELECT COUNT(*)  FROM documents  WHERE template_type = 'PPT';	cre_Doc_Template_Mgt
SELECT template_id, COUNT(document_id) AS document_count FROM documents GROUP BY template_id;	cre_Doc_Template_Mgt
SELECT template_id, COUNT(*) AS usage_count FROM document_templates GROUP BY template_id;	cre_Doc_Template_Mgt
SELECT template_id, type_code FROM document_templates WHERE template_id = (     SELECT template_id     FROM documents     GROUP BY template_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	cre_Doc_Template_Mgt
SELECT template_id, template_type_code FROM documents GROUP BY template_id, template_type_code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT template_id FROM document_templates GROUP BY template_id HAVING COUNT(document_id) > 1;	cre_Doc_Template_Mgt
SELECT template_id FROM documents GROUP BY template_id HAVING COUNT(document_id) > 1;	cre_Doc_Template_Mgt
SELECT id  FROM templates  WHERE id NOT IN (SELECT DISTINCT template_id FROM documents);	cre_Doc_Template_Mgt
SELECT id  FROM templates  WHERE id NOT IN (SELECT template_id FROM documents);	cre_Doc_Template_Mgt
SELECT COUNT(*) AS template_count FROM templates;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS template_count FROM templates;	cre_Doc_Template_Mgt
SELECT template_id, version_number, template_type_code  FROM templates;	cre_Doc_Template_Mgt
SELECT id, version_number, type_code FROM templates;	cre_Doc_Template_Mgt
SELECT DISTINCT template_type_code FROM templates;	cre_Doc_Template_Mgt
SELECT DISTINCT template_type_code FROM template_table;	cre_Doc_Template_Mgt
SELECT id  FROM templates  WHERE template_type_code IN ('PP', 'PPT');	cre_Doc_Template_Mgt
SELECT id FROM templates WHERE code IN ('PP', 'PPT');	cre_Doc_Template_Mgt
SELECT COUNT(*)  FROM templates  WHERE template_type_code = 'CV';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS template_count FROM templates WHERE template_type = 'CV';	cre_Doc_Template_Mgt
SELECT version_number, template_type_code  FROM templates  WHERE version_number > 5;	cre_Doc_Template_Mgt
SELECT version_number, template_type_code  FROM templates  WHERE version_number > 5;	cre_Doc_Template_Mgt
SELECT template_type_code, COUNT(*) AS number_of_templates FROM templates GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT template_type_code, COUNT(*) AS template_count FROM templates GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT template_type_code, COUNT(*) AS template_count FROM templates GROUP BY template_type_code ORDER BY template_count DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT template_type_code FROM templates GROUP BY template_type_code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT template_type_code FROM templates GROUP BY template_type_code HAVING COUNT(*) < 3;	cre_Doc_Template_Mgt
SELECT template_type_code FROM templates GROUP BY template_type_code HAVING COUNT(*) < 3;	cre_Doc_Template_Mgt
SELECT MIN(version_number) AS smallest_version, template_type_code FROM templates GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT MIN(version_number) AS lowest_version, template_type_code FROM templates GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT template_type_code  FROM document_templates  WHERE template_id = (SELECT template_id FROM documents WHERE document_name = 'Data base');	cre_Doc_Template_Mgt
SELECT template_type_code  FROM templates  WHERE template_id = (SELECT template_id FROM documents WHERE document_name = 'Data base');	cre_Doc_Template_Mgt
SELECT document_name  FROM document_templates  WHERE template_type_code = 'BK';	cre_Doc_Template_Mgt
SELECT document_name  FROM documents  WHERE template_code = 'BK';	cre_Doc_Template_Mgt
SELECT template_type_code, COUNT(document_id) AS document_count FROM documents GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT template_type_code, COUNT(document_id) AS document_count FROM documents GROUP BY template_type_code;	cre_Doc_Template_Mgt
SELECT template_type_code FROM documents GROUP BY template_type_code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT template_type_code FROM documents GROUP BY template_type_code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT template_type_code  FROM template_types  WHERE template_type_code NOT IN (SELECT DISTINCT template_type_code FROM documents);	cre_Doc_Template_Mgt
SELECT template_type_code  FROM template_types  WHERE template_type_code NOT IN (SELECT DISTINCT template_type_code FROM documents);	cre_Doc_Template_Mgt
SELECT template_type_code, description FROM template_types;	cre_Doc_Template_Mgt
SELECT type_code, description  FROM template_types;	cre_Doc_Template_Mgt
SELECT template_type_description  FROM template_types  WHERE template_type_code = 'AD';	cre_Doc_Template_Mgt
SELECT template_type_description  FROM template_types  WHERE template_type_code = 'AD';	cre_Doc_Template_Mgt
SELECT template_type_code  FROM template_types  WHERE template_type_description = 'Book';	cre_Doc_Template_Mgt
SELECT type_code  FROM template_types  WHERE description = 'Book';	cre_Doc_Template_Mgt
SELECT DISTINCT template_type_description  FROM templates  WHERE template_id IN (SELECT DISTINCT template_id FROM documents);	cre_Doc_Template_Mgt
SELECT DISTINCT template_description  FROM document_templates  WHERE template_id IN (SELECT DISTINCT template_id FROM documents);	cre_Doc_Template_Mgt
SELECT template_id  FROM templates  WHERE template_type_description = 'Presentation';	cre_Doc_Template_Mgt
SELECT id FROM templates WHERE description = 'Presentation';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS total_paragraphs FROM paragraphs;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS paragraph_count FROM paragraphs;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS paragraph_count  FROM paragraphs  WHERE document_id = (SELECT id FROM documents WHERE name = 'Summer Show');	cre_Doc_Template_Mgt
SELECT COUNT(*) AS paragraph_count FROM paragraphs WHERE document_id = (SELECT id FROM documents WHERE name = 'Summer Show');	cre_Doc_Template_Mgt
SELECT * FROM Paragraphs WHERE text = 'Korea ';	cre_Doc_Template_Mgt
SELECT * FROM Paragraphs WHERE text LIKE '%Korea%';	cre_Doc_Template_Mgt
SELECT paragraph_id, text  FROM paragraphs  WHERE document_id = (SELECT id FROM documents WHERE name = 'Welcome to NY');	cre_Doc_Template_Mgt
SELECT paragraph_id, paragraph_text  FROM paragraphs  WHERE document_title = 'Welcome to NY';	cre_Doc_Template_Mgt
SELECT paragraph_text  FROM document_paragraphs  WHERE document_title = 'Customer reviews';	cre_Doc_Template_Mgt
SELECT paragraph_text  FROM document_paragraphs  WHERE document_name = 'Customer reviews';	cre_Doc_Template_Mgt
SELECT document_id, COUNT(paragraph_id) AS number_of_paragraphs FROM documents JOIN paragraphs ON documents.id = paragraphs.document_id GROUP BY document_id ORDER BY document_id;	cre_Doc_Template_Mgt
SELECT document_id, COUNT(paragraph_id) AS paragraph_count FROM document_paragraphs GROUP BY document_id ORDER BY document_id;	cre_Doc_Template_Mgt
SELECT document_id, document_name, COUNT(paragraph_id) AS number_of_paragraphs FROM documents LEFT JOIN paragraphs ON documents.document_id = paragraphs.document_id GROUP BY document_id, document_name;	cre_Doc_Template_Mgt
SELECT document_id, document_name, COUNT(paragraph_id) AS paragraph_count FROM documents LEFT JOIN paragraphs ON documents.document_id = paragraphs.document_id GROUP BY document_id, document_name;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_count >= 2;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_count >= 2;	cre_Doc_Template_Mgt
SELECT document_id, document_name FROM documents ORDER BY paragraph_count DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT id, name  FROM documents  ORDER BY paragraph_count DESC  LIMIT 1;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  ORDER BY paragraph_count ASC  LIMIT 1;	cre_Doc_Template_Mgt
SELECT id  FROM documents  ORDER BY paragraph_count ASC  LIMIT 1;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_count BETWEEN 1 AND 2;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_count BETWEEN 1 AND 2;	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_text IN ('Brazil', 'Ireland');	cre_Doc_Template_Mgt
SELECT document_id  FROM documents  WHERE paragraph_text LIKE '%Brazil%'  AND paragraph_text LIKE '%Ireland%';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS number_of_teachers FROM teachers;	course_teach
SELECT COUNT(*) AS total_teachers FROM teachers;	course_teach
SELECT name FROM teachers ORDER BY age ASC;	course_teach
SELECT name FROM teachers ORDER BY age ASC;	course_teach
SELECT age, hometown FROM teachers;	course_teach
SELECT age, hometown FROM teachers;	course_teach
SELECT name FROM teachers WHERE hometown <> 'Little Lever Urban District';	course_teach
SELECT name FROM teachers WHERE hometown <> 'Little Lever Urban District';	course_teach
SELECT name FROM teachers WHERE age IN (32, 33);	course_teach
SELECT name FROM teachers WHERE age IN (32, 33);	course_teach
SELECT hometown  FROM teachers  ORDER BY birthdate DESC  LIMIT 1;	course_teach
SELECT origin  FROM teachers  ORDER BY birth_date DESC  LIMIT 1;	course_teach
SELECT hometown, COUNT(*) AS number_of_teachers FROM teachers GROUP BY hometown;	course_teach
SELECT hometown, COUNT(*) AS teacher_count FROM teachers GROUP BY hometown;	course_teach
SELECT hometown, COUNT(*) AS count FROM teachers GROUP BY hometown ORDER BY count DESC LIMIT 1;	course_teach
SELECT hometown, COUNT(*) AS count FROM teachers GROUP BY hometown ORDER BY count DESC LIMIT 1;	course_teach
SELECT hometown FROM teachers GROUP BY hometown HAVING COUNT(*) >= 2;	course_teach
SELECT town FROM teachers GROUP BY town HAVING COUNT(*) >= 2;	course_teach
SELECT teachers.name AS teacher_name, courses.name AS course_name FROM teachers JOIN courses ON teachers.id = courses.teacher_id;	course_teach
SELECT teacher.name AS teacher_name, course.name AS course_name FROM teacher JOIN course ON teacher.id = course.teacher_id;	course_teach
SELECT teacher_name, course_name  FROM courses  ORDER BY teacher_name ASC;	course_teach
SELECT teachers.name AS teacher_name, courses.name AS course_name FROM teachers JOIN courses ON teachers.id = courses.teacher_id ORDER BY teachers.name ASC;	course_teach
SELECT teacher_name  FROM courses  WHERE course_name = 'math';	course_teach
SELECT DISTINCT teacher_name  FROM courses  WHERE course_subject = 'Math';	course_teach
SELECT teacher_name, COUNT(course_id) AS number_of_courses FROM courses GROUP BY teacher_name;	course_teach
SELECT teacher_name, COUNT(course_id) AS course_count FROM courses GROUP BY teacher_name;	course_teach
SELECT teacher_name FROM courses GROUP BY teacher_name HAVING COUNT(course_id) >= 2;	course_teach
SELECT teacher_name FROM courses GROUP BY teacher_name HAVING COUNT(course_id) >= 2;	course_teach
SELECT name  FROM teachers  WHERE teacher_id NOT IN (SELECT DISTINCT teacher_id FROM courses);	course_teach
SELECT DISTINCT t.name FROM teachers t JOIN courses c ON t.id = c.teacher_id WHERE c.arranged = false;	course_teach
SELECT COUNT(*)  FROM visitors  WHERE age < 30;	museum_visit
SELECT visitor_name  FROM visitors  WHERE membership_level > 4  ORDER BY membership_level DESC;	museum_visit
SELECT AVG(age) AS average_age FROM visitors WHERE membership_level <= 4;	museum_visit
SELECT name, membership_level  FROM visitors  WHERE membership_level > 4  ORDER BY age DESC;	museum_visit
SELECT id, name  FROM museums  ORDER BY staff_count DESC  LIMIT 1;	museum_visit
SELECT AVG(staff_count) AS average_staff FROM museums WHERE opening_year < 2009;	museum_visit
SELECT opening_year, staff_number  FROM museums  WHERE name = 'Plaza Museum';	museum_visit
SELECT name  FROM museums  WHERE staff_count > (SELECT MIN(staff_count)                        FROM museums                        WHERE opening_year > 2010);	museum_visit
SELECT v.id, v.name, v.age FROM visitors v JOIN museum_visits mv ON v.id = mv.visitor_id GROUP BY v.id, v.name, v.age HAVING COUNT(mv.museum_id) > 1;	museum_visit
SELECT id, name, membership_level FROM visitors WHERE id IN (     SELECT visitor_id     FROM tickets     GROUP BY visitor_id     ORDER BY SUM(amount) DESC     LIMIT 1 );	museum_visit
SELECT museum_id, museum_name FROM museum_visit GROUP BY museum_id, museum_name ORDER BY COUNT(*) DESC LIMIT 1;	museum_visit
SELECT name FROM museums WHERE id NOT IN (SELECT DISTINCT museum_id FROM visits);	museum_visit
SELECT name, age  FROM visitors  WHERE visitor_id = (     SELECT visitor_id      FROM tickets      ORDER BY number_of_tickets DESC      LIMIT 1 );	museum_visit
SELECT AVG(tickets_bought) AS average_tickets, MAX(tickets_bought) AS maximum_tickets FROM museum_visit;	museum_visit
SELECT SUM(ticket_price) AS total_ticket_expense FROM visitors WHERE membership_level = 1;	museum_visit
SELECT v.name FROM visitors v JOIN visits vi1 ON v.id = vi1.visitor_id JOIN museums m1 ON vi1.museum_id = m1.id JOIN visits vi2 ON v.id = vi2.visitor_id JOIN museums m2 ON vi2.museum_id = m2.id WHERE m1.opened_year < 2009 AND m2.opened_year > 2011 GROUP BY v.name HAVING COUNT(DISTINCT m1.id) > 0 AND COUNT(DISTINCT m2.id) > 0;	museum_visit
SELECT COUNT(DISTINCT visitor_id)  FROM museum_visits  WHERE visitor_id NOT IN (     SELECT DISTINCT visitor_id      FROM museum_visits      JOIN museums ON museum_visits.museum_id = museums.id      WHERE museums.opening_year > 2010 );	museum_visit
SELECT COUNT(*)  FROM museums  WHERE year_opened > 2013 OR year_opened < 2008;	museum_visit
SELECT COUNT(*) AS total_players FROM players;	wta_1
SELECT COUNT(*) AS player_count FROM players;	wta_1
SELECT COUNT(*) AS total_matches FROM matches;	wta_1
SELECT COUNT(*) AS match_count FROM matches;	wta_1
SELECT first_name, birth_date  FROM players  WHERE country_code = 'USA';	wta_1
SELECT first_name, birth_date  FROM players  WHERE country = 'USA';	wta_1
SELECT      AVG(CASE WHEN result = 'loser' THEN age END) AS average_age_losers,     AVG(CASE WHEN result = 'winner' THEN age END) AS average_age_winners FROM matches;	wta_1
SELECT      AVG(CASE WHEN result = 'winner' THEN age END) AS average_winner_age,     AVG(CASE WHEN result = 'loser' THEN age END) AS average_loser_age FROM matches;	wta_1
SELECT AVG(rank) AS average_rank FROM matches WHERE result = 'winner';	wta_1
SELECT AVG(rank) AS average_rank FROM matches WHERE result = 'winner';	wta_1
SELECT MAX(rank) AS highest_loser_rank FROM matches WHERE result = 'loser';	wta_1
SELECT MIN(rank) AS best_rank FROM matches WHERE result = 'loser';	wta_1
SELECT COUNT(DISTINCT country_code) AS distinct_country_codes FROM players;	wta_1
SELECT COUNT(DISTINCT country) AS distinct_countries FROM players;	wta_1
SELECT COUNT(DISTINCT loser_name) AS distinct_loser_count FROM matches;	wta_1
SELECT COUNT(DISTINCT loser_name) AS different_loser_names FROM matches;	wta_1
SELECT tourney_name  FROM tournaments  WHERE match_count > 10;	wta_1
SELECT tournament_name  FROM tournaments  WHERE match_count > 10;	wta_1
SELECT DISTINCT w1.name FROM winners w1 JOIN winners w2 ON w1.name = w2.name WHERE w1.year = 2013 AND w2.year = 2016;	wta_1
SELECT DISTINCT player_name FROM matches WHERE year IN (2013, 2016) GROUP BY player_name HAVING COUNT(DISTINCT year) = 2;	wta_1
SELECT COUNT(*) AS total_matches FROM matches WHERE YEAR(match_date) IN (2013, 2016);	wta_1
SELECT COUNT(*)  FROM matches  WHERE year IN (2013, 2016);	wta_1
SELECT DISTINCT p.country_code, p.first_name FROM players p JOIN results r1 ON p.player_id = r1.player_id JOIN tournaments t1 ON r1.tournament_id = t1.tournament_id JOIN results r2 ON p.player_id = r2.player_id JOIN tournaments t2 ON r2.tournament_id = t2.tournament_id WHERE t1.tournament_name = 'WTA Championships'    AND t2.tournament_name = 'Australian Open'   AND r1.result = 'Won'    AND r2.result = 'Won';	wta_1
SELECT p.first_name, p.country_code FROM players p JOIN titles t1 ON p.player_id = t1.player_id JOIN titles t2 ON p.player_id = t2.player_id WHERE t1.tournament = 'WTA Championships' AND t1.result = 'Won'   AND t2.tournament = 'Australian Open' AND t2.result = 'Won';	wta_1
SELECT first_name, country_code  FROM players  ORDER BY birth_date ASC  LIMIT 1;	wta_1
SELECT first_name, country_code  FROM players  ORDER BY birth_date ASC  LIMIT 1;	wta_1
SELECT first_name, last_name  FROM players  ORDER BY birth_date;	wta_1
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM players ORDER BY birth_date;	wta_1
SELECT first_name, last_name  FROM players  WHERE hand = 'L'  ORDER BY birth_date;	wta_1
SELECT full_name  FROM players  WHERE handedness = 'left'  ORDER BY birth_date;	wta_1
SELECT first_name, country_code FROM players WHERE player_id = (     SELECT player_id     FROM tours     GROUP BY player_id     ORDER BY COUNT(tour_id) DESC     LIMIT 1 );	wta_1
SELECT first_name, country_code  FROM players  WHERE player_id = (SELECT player_id                     FROM tours                     GROUP BY player_id                     ORDER BY COUNT(tour_id) DESC                     LIMIT 1);	wta_1
SELECT year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY match_count DESC LIMIT 1;	wta_1
SELECT YEAR(match_date) AS year, COUNT(*) AS match_count FROM matches GROUP BY YEAR(match_date) ORDER BY match_count DESC LIMIT 1;	wta_1
SELECT player_name, rank_points FROM winners WHERE player_id = (     SELECT player_id     FROM winners     GROUP BY player_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	wta_1
SELECT winner_name, rank_points  FROM winners  ORDER BY matches_won DESC  LIMIT 1;	wta_1
SELECT winner_name  FROM tournament_winners  WHERE tournament_name = 'Australian Open'  ORDER BY rank_points DESC  LIMIT 1;	wta_1
SELECT winner_name  FROM tournament_results  WHERE tournament_name = 'Australian Open'  ORDER BY rank_points DESC  LIMIT 1;	wta_1
SELECT winner, loser  FROM matches  WHERE match_id = (SELECT match_id                    FROM matches                    ORDER BY duration DESC                    LIMIT 1);	wta_1
SELECT winner_name, loser_name  FROM matches  ORDER BY match_duration DESC  LIMIT 1;	wta_1
SELECT first_name, AVG(ranking) AS average_ranking FROM players GROUP BY first_name;	wta_1
SELECT first_name, AVG(ranking) AS average_ranking FROM players GROUP BY first_name;	wta_1
SELECT first_name, SUM(ranking_points) AS total_ranking_points FROM players GROUP BY first_name;	wta_1
SELECT first_name, SUM(ranking_points) AS total_ranking_points FROM players GROUP BY first_name;	wta_1
SELECT country, COUNT(player_id) AS number_of_players FROM players GROUP BY country;	wta_1
SELECT country, COUNT(*) AS player_count FROM players GROUP BY country;	wta_1
SELECT country_code  FROM players  GROUP BY country_code  ORDER BY COUNT(*) DESC  LIMIT 1;	wta_1
SELECT country_code  FROM players  GROUP BY country_code  ORDER BY COUNT(*) DESC  LIMIT 1;	wta_1
SELECT country_code  FROM players  GROUP BY country_code  HAVING COUNT(*) > 50;	wta_1
SELECT country_code  FROM players  GROUP BY country_code  HAVING COUNT(*) > 50;	wta_1
SELECT ranking_date, COUNT(tour_id) AS total_tours FROM tours GROUP BY ranking_date;	wta_1
SELECT ranking_date, COUNT(tour_id) AS total_tours FROM tours GROUP BY ranking_date;	wta_1
SELECT YEAR(match_date) AS year, COUNT(*) AS number_of_matches FROM matches GROUP BY YEAR(match_date) ORDER BY year;	wta_1
SELECT YEAR(match_date) AS year, COUNT(*) AS matches_played FROM matches GROUP BY YEAR(match_date) ORDER BY year;	wta_1
SELECT name, rank  FROM winners  ORDER BY birth_date DESC  LIMIT 3;	wta_1
SELECT name, rank FROM winners ORDER BY birth_date DESC LIMIT 3;	wta_1
SELECT COUNT(DISTINCT winner_id)  FROM wta_championships  WHERE left_handed = 'Yes';	wta_1
SELECT COUNT(*)  FROM winners  WHERE handedness = 'left' AND event = 'WTA Championships';	wta_1
SELECT first_name, country_code, birth_date FROM winners ORDER BY rank_points DESC LIMIT 1;	wta_1
SELECT first_name, country_code, birth_date FROM players WHERE player_id = (     SELECT player_id     FROM matches     ORDER BY winner_rank_points DESC     LIMIT 1 );	wta_1
SELECT hand_type, COUNT(player_id) AS number_of_players FROM players GROUP BY hand_type;	wta_1
SELECT hand_type, COUNT(player_id) AS player_count FROM players GROUP BY hand_type;	wta_1
SELECT COUNT(*) AS captured_ships FROM battle_death WHERE status = 'Captured';	battle_death
SELECT name, tonnage  FROM battle_death  ORDER BY name DESC;	battle_death
SELECT name, date, result FROM battles;	battle_death
SELECT MAX(death_toll) AS max_death_toll, MIN(death_toll) AS min_death_toll FROM battle_death GROUP BY battle_id;	battle_death
SELECT AVG(injuries) AS average_injuries FROM battle_death;	battle_death
SELECT death, injury  FROM battle_death  WHERE ship_tonnage = 't';	battle_death
SELECT name, results  FROM battles  WHERE bulgarian_commander != 'Boril';	battle_death
SELECT DISTINCT battle_id, battle_name  FROM battles  WHERE battle_id IN (     SELECT battle_id      FROM ships      WHERE ship_type = 'Brig' AND lost = 1 );	battle_death
SELECT id, name  FROM battles  WHERE total_killed > 10;	battle_death
SELECT ship_id, ship_name FROM battle_death ORDER BY total_injuries DESC LIMIT 1;	battle_death
SELECT DISTINCT battle_name  FROM battles  WHERE (commander1 = 'Kaloyan' AND commander2 = 'Baldwin I')     OR (commander1 = 'Baldwin I' AND commander2 = 'Kaloyan');	battle_death
SELECT COUNT(DISTINCT result) AS different_results FROM battles;	battle_death
SELECT COUNT(*)  FROM battles  WHERE id NOT IN (     SELECT battle_id      FROM ships      WHERE tonnage = '225' AND lost = 1 );	battle_death
SELECT b.name, b.date FROM battles b JOIN ships s1 ON b.id = s1.battle_id JOIN ships s2 ON b.id = s2.battle_id WHERE s1.name = 'Lettice' AND s2.name = 'HMS Atalanta';	battle_death
SELECT b.name, b.result, c.commander_name FROM battles b JOIN commanders c ON b.commander_id = c.id WHERE b.location = 'English Channel' AND b.ships_lost = 0 AND c.nationality = 'Bulgarian';	battle_death
SELECT notes FROM death_events WHERE notes LIKE '%East%';	battle_death
SELECT address_line1, address_line2 FROM student_transcripts_tracking;	student_transcripts_tracking
SELECT address_line1, address_line2 FROM student_transcripts_tracking;	student_transcripts_tracking
SELECT COUNT(*) AS total_courses FROM courses;	student_transcripts_tracking
SELECT COUNT(*) AS total_courses FROM courses;	student_transcripts_tracking
SELECT description FROM courses WHERE course_name = 'Math';	student_transcripts_tracking
SELECT description FROM courses WHERE subject = 'Math';	student_transcripts_tracking
SELECT zip_code  FROM addresses  WHERE city = 'Port Chelsea';	student_transcripts_tracking
SELECT zip_code  FROM student_transcripts_tracking  WHERE city = 'Port Chelsea';	student_transcripts_tracking
SELECT department_name, department_id FROM degrees GROUP BY department_name, department_id ORDER BY COUNT(degree_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT department_name, department_id FROM departments WHERE department_id IN (     SELECT department_id     FROM degrees     GROUP BY department_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	student_transcripts_tracking
SELECT COUNT(DISTINCT department_id) AS department_count FROM degrees WHERE department_id IS NOT NULL;	student_transcripts_tracking
SELECT COUNT(DISTINCT department) AS number_of_departments FROM degrees;	student_transcripts_tracking
SELECT COUNT(DISTINCT degree_name) AS different_degree_names FROM degrees;	student_transcripts_tracking
SELECT COUNT(DISTINCT degree) AS different_degrees FROM degrees_offered;	student_transcripts_tracking
SELECT COUNT(DISTINCT degree_name) AS number_of_degrees FROM degrees WHERE department = 'Engineering';	student_transcripts_tracking
SELECT COUNT(DISTINCT degree) AS degree_count FROM student_transcripts_tracking WHERE department = 'Engineering';	student_transcripts_tracking
SELECT section_name, section_description FROM sections;	student_transcripts_tracking
SELECT section_name, section_description FROM sections;	student_transcripts_tracking
SELECT course_name, course_id FROM courses WHERE (SELECT COUNT(*) FROM sections WHERE sections.course_id = courses.course_id) <= 2;	student_transcripts_tracking
SELECT course_id, course_name  FROM courses  WHERE (SELECT COUNT(*) FROM sections WHERE sections.course_id = courses.course_id) < 2;	student_transcripts_tracking
SELECT section_name FROM student_transcripts_tracking ORDER BY section_name DESC;	student_transcripts_tracking
SELECT section_name  FROM sections  ORDER BY section_name DESC;	student_transcripts_tracking
SELECT semester_id, semester_name FROM student_transcripts_tracking GROUP BY semester_id, semester_name ORDER BY COUNT(student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT semester, name, id FROM (     SELECT semester, name, id, COUNT(student_id) AS student_count     FROM student_transcripts_tracking     GROUP BY semester, name, id ) AS semester_counts WHERE (semester, student_count) IN (     SELECT semester, MAX(student_count)     FROM (         SELECT semester, COUNT(student_id) AS student_count         FROM student_transcripts_tracking         GROUP BY semester, name, id     ) AS counts     GROUP BY semester );	student_transcripts_tracking
SELECT description  FROM departments  WHERE name LIKE '%the computer%';	student_transcripts_tracking
SELECT department_description  FROM student_transcripts_tracking  WHERE student_name LIKE '%computer%';	student_transcripts_tracking
SELECT first_name, middle_name, last_name, student_id FROM student_transcripts WHERE student_id IN (     SELECT student_id     FROM enrollments     GROUP BY student_id, semester     HAVING COUNT(DISTINCT degree_program_id) = 2 );	student_transcripts_tracking
SELECT student_id, first_name, middle_name, last_name FROM student_transcripts WHERE student_id IN (     SELECT student_id     FROM enrollments     WHERE semester = 'current_semester'  -- Replace 'current_semester' with the actual semester value     GROUP BY student_id     HAVING COUNT(DISTINCT degree_program_id) = 2 );	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM students  WHERE degree_program = 'Bachelor';	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM students  WHERE program_type = 'Bachelors';	student_transcripts_tracking
SELECT program, COUNT(*) AS student_count FROM student_transcripts GROUP BY program ORDER BY student_count DESC LIMIT 1;	student_transcripts_tracking
SELECT degree_summary_name FROM student_transcripts_tracking GROUP BY degree_summary_name ORDER BY COUNT(student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT program_id, program_summary FROM student_transcripts_tracking GROUP BY program_id, program_summary ORDER BY COUNT(student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT program_id, degree_summary FROM student_transcripts_tracking GROUP BY program_id, degree_summary ORDER BY COUNT(student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT student_id, first_name, middle_name, last_name, COUNT(enrollment_id) AS number_of_enrollments FROM student_enrollments GROUP BY student_id, first_name, middle_name, last_name ORDER BY number_of_enrollments DESC LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name, student_id, COUNT(enrollment_id) AS number_of_enrollments FROM student_enrollments GROUP BY student_id, first_name, middle_name, last_name ORDER BY number_of_enrollments DESC LIMIT 1;	student_transcripts_tracking
SELECT semester_name  FROM semesters  WHERE semester_name NOT IN (SELECT DISTINCT semester_name FROM enrollments);	student_transcripts_tracking
SELECT semester_name  FROM semesters  WHERE semester_id NOT IN (SELECT DISTINCT semester_id FROM enrollments);	student_transcripts_tracking
SELECT DISTINCT course_name  FROM courses  WHERE course_id IN (SELECT course_id FROM enrollments);	student_transcripts_tracking
SELECT DISTINCT course_name  FROM enrollments  WHERE student_id IS NOT NULL;	student_transcripts_tracking
SELECT course_name  FROM courses  ORDER BY enrollment_count DESC  LIMIT 1;	student_transcripts_tracking
SELECT course_name  FROM courses  ORDER BY student_count DESC  LIMIT 1;	student_transcripts_tracking
SELECT last_name  FROM students  WHERE state = 'North Carolina'  AND student_id NOT IN (SELECT student_id FROM registrations);	student_transcripts_tracking
SELECT last_name  FROM students  WHERE state = 'North Carolina'  AND student_id NOT IN (SELECT student_id FROM registrations);	student_transcripts_tracking
SELECT transcript_date, transcript_id FROM transcripts WHERE transcript_id IN (     SELECT transcript_id     FROM course_results     GROUP BY transcript_id     HAVING COUNT(course_id) >= 2 );	student_transcripts_tracking
SELECT transcript_id, transcript_date FROM transcripts WHERE (SELECT COUNT(*) FROM courses WHERE courses.transcript_id = transcripts.transcript_id) >= 2;	student_transcripts_tracking
SELECT phone_number  FROM students  WHERE first_name = 'Timmothy' AND last_name = 'Ward';	student_transcripts_tracking
SELECT mobile_phone  FROM students  WHERE name = 'Timmothy Ward';	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM students ORDER BY registration_date LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM students  ORDER BY registration_date  LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM graduates  ORDER BY graduation_date ASC  LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM graduates  ORDER BY graduation_date ASC  LIMIT 1;	student_transcripts_tracking
SELECT first_name  FROM student_transcripts  WHERE permanent_address <> current_address;	student_transcripts_tracking
SELECT first_name  FROM students  WHERE permanent_address <> current_address;	student_transcripts_tracking
SELECT address_id, COUNT(student_id) AS student_count FROM student_transcripts_tracking GROUP BY address_id ORDER BY student_count DESC LIMIT 1;	student_transcripts_tracking
SELECT address_id, line_1, line_2 FROM addresses WHERE address_id = (     SELECT address_id     FROM students     GROUP BY address_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	student_transcripts_tracking
SELECT AVG(print_date) AS average_print_date FROM transcripts WHERE print_date IS NOT NULL;	student_transcripts_tracking
SELECT AVG(transcript_date) AS average_transcript_date FROM student_transcripts;	student_transcripts_tracking
SELECT release_date, details  FROM transcripts  ORDER BY release_date ASC  LIMIT 1;	student_transcripts_tracking
SELECT MIN(release_date) AS earliest_transcript_release_date, * FROM transcripts WHERE release_date IS NOT NULL;	student_transcripts_tracking
SELECT COUNT(*) AS total_transcripts_released FROM transcripts WHERE status = 'released';	student_transcripts_tracking
SELECT COUNT(*) AS total_transcripts FROM transcripts;	student_transcripts_tracking
SELECT MAX(release_date) AS last_transcript_release_date FROM transcripts;	student_transcripts_tracking
SELECT MAX(release_date) AS last_transcript_release FROM transcripts;	student_transcripts_tracking
SELECT course_enrollment_id, COUNT(*) AS transcript_count FROM transcripts GROUP BY course_enrollment_id ORDER BY transcript_count DESC LIMIT 1;	student_transcripts_tracking
SELECT enrollment_id, COUNT(*) AS course_count FROM student_transcripts_tracking GROUP BY enrollment_id ORDER BY course_count DESC LIMIT 1;	student_transcripts_tracking
SELECT transcript_date, transcript_id FROM student_transcripts ORDER BY result_count ASC LIMIT 1;	student_transcripts_tracking
SELECT transcript_id, date FROM transcripts ORDER BY number_of_results ASC LIMIT 1;	student_transcripts_tracking
SELECT semester FROM student_enrollment WHERE degree IN ('Master', 'Bachelor') GROUP BY semester HAVING COUNT(DISTINCT degree) = 2;	student_transcripts_tracking
SELECT semester_id  FROM student_enrollment  WHERE program IN ('Masters', 'Bachelors')  GROUP BY semester_id  HAVING COUNT(DISTINCT program) = 2;	student_transcripts_tracking
SELECT COUNT(DISTINCT address) AS different_addresses FROM student_transcripts_tracking WHERE current_status = 'active';	student_transcripts_tracking
SELECT DISTINCT address  FROM student_transcripts  WHERE address IS NOT NULL;	student_transcripts_tracking
SELECT * FROM students ORDER BY student_name DESC;	student_transcripts_tracking
SELECT * FROM students ORDER BY last_name DESC;	student_transcripts_tracking
SELECT * FROM sections WHERE section_id = 'h';	student_transcripts_tracking
SELECT description  FROM sections  WHERE section_name = 'h';	student_transcripts_tracking
SELECT first_name  FROM students  WHERE country = 'Haiti' OR cell_phone = '09700166582';	student_transcripts_tracking
SELECT first_name  FROM students  WHERE country = 'Haiti' AND residency_status = 'permanent'     OR cell_phone = '09700166582';	student_transcripts_tracking
SELECT title FROM cartoons ORDER BY title ASC;	tvshow
SELECT title FROM cartoons ORDER BY title ASC;	tvshow
SELECT * FROM cartoons WHERE director = 'Ben Jones';	tvshow
SELECT name  FROM cartoons  WHERE director = 'Ben Jones';	tvshow
SELECT COUNT(*)  FROM cartoons  WHERE writer = 'Joseph Kuhr';	tvshow
SELECT COUNT(*)  FROM cartoons  WHERE writer = 'Joseph Kuhr';	tvshow
SELECT title, director  FROM cartoons  ORDER BY air_date;	tvshow
SELECT name, director  FROM cartoons  ORDER BY air_date;	tvshow
SELECT title  FROM shows  WHERE genre = 'cartoon' AND director IN ('Ben Jones', 'Brandon Vietti');	tvshow
SELECT title  FROM cartoons  WHERE director IN ('Ben Jones', 'Brandon Vietti');	tvshow
SELECT country, COUNT(*) AS number_of_tv_channels FROM tv_channels GROUP BY country ORDER BY number_of_tv_channels DESC LIMIT 1;	tvshow
SELECT country, COUNT(channel_id) AS channel_count FROM tv_channels GROUP BY country ORDER BY channel_count DESC LIMIT 1;	tvshow
SELECT COUNT(DISTINCT series_name), COUNT(DISTINCT content) FROM TV_Channel;	tvshow
SELECT COUNT(DISTINCT series_name) AS different_series_count, COUNT(DISTINCT content_name) AS different_contents_count FROM TV_Channel;	tvshow
SELECT content FROM tv_channels WHERE serial_name = 'Sky Radio';	tvshow
SELECT content FROM series WHERE title = 'Sky Radio';	tvshow
SELECT Package_Option  FROM tv_channels  WHERE serial_name = 'Sky Radio';	tvshow
SELECT PackageOptions  FROM TVChannels  WHERE SeriesName = 'Sky Radio';	tvshow
SELECT COUNT(*) FROM tv_channels WHERE language = 'English';	tvshow
SELECT COUNT(*)  FROM tv_channels  WHERE language = 'English';	tvshow
SELECT language, COUNT(channel_id) AS number_of_channels FROM tv_channels GROUP BY language ORDER BY number_of_channels ASC LIMIT 1;	tvshow
SELECT language, COUNT(channel_id) AS channel_count FROM tv_channels GROUP BY language ORDER BY channel_count ASC LIMIT 1;	tvshow
SELECT language, COUNT(DISTINCT channel_id) AS number_of_channels FROM tv_channels GROUP BY language;	tvshow
SELECT language, COUNT(DISTINCT channel_id) AS number_of_channels FROM tv_channels GROUP BY language;	tvshow
SELECT tv_channel.name, series.name  FROM tv_channel  JOIN series ON tv_channel.id = series.tv_channel_id  WHERE series.title = 'The Rise of the Blue Beetle!';	tvshow
SELECT series_name  FROM tv_shows  WHERE channel_id = (SELECT channel_id FROM cartoons WHERE title = 'The Rise of the Blue Beetle');	tvshow
SELECT title  FROM tvshows  WHERE genre = 'Cartoon' AND channel = 'Sky Radio';	tvshow
SELECT title  FROM cartools  WHERE channel_id = (SELECT id FROM tv_channels WHERE series_name = 'Sky Radio');	tvshow
SELECT Episode FROM tvshow ORDER BY rating;	tvshow
SELECT * FROM episodes ORDER BY rating DESC;	tvshow
SELECT t.title AS TV_Series, e.episode_number AS Episode, e.rating AS Rating FROM tv_series t JOIN episodes e ON t.id = e.tv_series_id ORDER BY t.rating DESC LIMIT 3;	tvshow
SELECT episode_title, rating FROM tv_series ORDER BY rating DESC LIMIT 3;	tvshow
SELECT MIN(share) AS minimum_share, MAX(share) AS maximum_share FROM tv_series;	tvshow
SELECT MAX(share) AS max_share, MIN(share) AS min_share FROM tv_series;	tvshow
SELECT air_date  FROM episodes  WHERE episode_title = 'A Love of a Lifetime';	tvshow
SELECT air_date  FROM episodes  WHERE title = 'A Love of a Lifetime';	tvshow
SELECT WeeklyRank  FROM tv_series  WHERE Episode = 'A Love of a Lifetime';	tvshow
SELECT weekly_rank  FROM episodes  WHERE title = 'A Love of a Lifetime';	tvshow
SELECT tv_channel.name AS tv_channel_name, tv_series.name AS series_name FROM tv_series JOIN episodes ON tv_series.id = episodes.series_id JOIN tv_channel ON tv_series.channel_id = tv_channel.id WHERE episodes.title = 'A Love of a Lifetime';	tvshow
SELECT series.name  FROM series  JOIN episodes ON series.id = episodes.series_id  WHERE episodes.title = 'A Love of a Lifetime';	tvshow
SELECT Episode  FROM tvshow  WHERE Channel = 'Sky Radio';	tvshow
SELECT episode FROM tvshows WHERE series_name = 'Sky Radio';	tvshow
SELECT director, COUNT(*) AS number_of_cartoons FROM cartoons WHERE director IN (SELECT name FROM directors) GROUP BY director;	tvshow
SELECT director, COUNT(*) AS cartoon_count FROM tvshows WHERE genre = 'Cartoon' GROUP BY director;	tvshow
SELECT production_code, channel  FROM tvshows  WHERE genre = 'cartoon'  ORDER BY air_date DESC  LIMIT 1;	tvshow
SELECT production_code, channel  FROM tvshows  WHERE genre = 'cartoon'  ORDER BY release_date DESC  LIMIT 1;	tvshow
SELECT package_choice, series_name  FROM tv_channels  WHERE tv_quality = 'high definition';	tvshow
SELECT package_options, series_name  FROM tv_channels  WHERE supports_hd = true;	tvshow
SELECT DISTINCT c.country_name FROM countries c JOIN tv_channels tc ON c.country_id = tc.country_id JOIN shows s ON tc.channel_id = s.channel_id JOIN cartoons ca ON s.show_id = ca.show_id WHERE ca.writer = 'Todd Casey';	tvshow
SELECT DISTINCT country FROM tv_shows WHERE genre = 'Cartoon' AND writer = 'Todd Casey';	tvshow
SELECT DISTINCT country FROM tv_channels WHERE channel_id NOT IN (     SELECT channel_id     FROM cartoons     WHERE writer = 'Todd Casey' );	tvshow
SELECT DISTINCT country FROM shows WHERE genre != 'cartoon' OR writer != 'Todd Casey';	tvshow
SELECT s.series_name, c.country FROM series s JOIN channels c ON s.channel_id = c.channel_id JOIN cartoons ca ON s.series_id = ca.series_id WHERE ca.director IN ('Ben Jones', 'Michael Chang');	tvshow
SELECT DISTINCT tv_series.name AS series_name, tv_channels.country FROM tv_series JOIN tv_channels ON tv_series.channel_id = tv_channels.id JOIN cartoons ON tv_series.id = cartoons.series_id WHERE cartoons.director IN ('Ben Jones', 'Michael Chang');	tvshow
SELECT pixel_aspect_ratio, nation  FROM tv_channels  WHERE language != 'English';	tvshow
SELECT pixel_aspect_ratio, country_of_origin  FROM tv_channels  WHERE language != 'English';	tvshow
SELECT id  FROM tv_channels  WHERE country IN (     SELECT country      FROM tv_channels      GROUP BY country      HAVING COUNT(*) > 2 );	tvshow
SELECT channel_id  FROM tv_channels  GROUP BY channel_id  HAVING COUNT(*) > 2;	tvshow
SELECT DISTINCT channel_id  FROM tv_channels  WHERE channel_id NOT IN (     SELECT DISTINCT channel_id      FROM cartoons      WHERE director = 'Ben Jones' );	tvshow
SELECT DISTINCT channel_id  FROM tv_channels  WHERE channel_id NOT IN (     SELECT DISTINCT channel_id      FROM cartoons      WHERE director = 'Ben Jones' );	tvshow
SELECT package_option  FROM tv_channels  WHERE channel_id NOT IN (     SELECT channel_id      FROM cartoons      WHERE director = 'Ben Jones' );	tvshow
SELECT DISTINCT package_options FROM tv_channels WHERE channel_id NOT IN (     SELECT channel_id     FROM cartoons     WHERE director = 'Ben Jones' );	tvshow
SELECT COUNT(*) AS total_players FROM players;	poker_player
SELECT COUNT(*) AS number_of_players FROM players;	poker_player
SELECT earnings FROM poker_players ORDER BY earnings DESC;	poker_player
SELECT player_name, earnings  FROM poker_players  ORDER BY earnings DESC;	poker_player
SELECT final_table, best_finish  FROM poker_player;	poker_player
SELECT player_name, final_tables, best_finish FROM poker_player;	poker_player
SELECT AVG(earnings) AS average_earnings FROM poker_players;	poker_player
SELECT AVG(earnings) AS average_earnings FROM poker_players;	poker_player
SELECT money_rank  FROM poker_player  WHERE earnings = (SELECT MAX(earnings) FROM poker_player);	poker_player
SELECT money_rank  FROM poker_player  WHERE earnings = (SELECT MAX(earnings) FROM poker_player);	poker_player
SELECT MAX(final_tables)  FROM poker_players  WHERE earnings < 200000;	poker_player
SELECT MAX(final_tables)  FROM poker_player  WHERE earnings < 200000;	poker_player
SELECT name FROM poker_players;	poker_player
SELECT name FROM poker_players;	poker_player
SELECT name FROM poker_players WHERE earnings > 300000;	poker_player
SELECT name FROM poker_players WHERE earnings > 300000;	poker_player
SELECT player_name  FROM poker_players  ORDER BY final_tables ASC;	poker_player
SELECT player_name FROM poker_players ORDER BY final_tables ASC;	poker_player
SELECT birth_date  FROM poker_players  ORDER BY earnings ASC  LIMIT 1;	poker_player
SELECT birth_date  FROM poker_player  ORDER BY earnings ASC  LIMIT 1;	poker_player
SELECT money_rank  FROM poker_players  WHERE height = (SELECT MAX(height) FROM poker_players);	poker_player
SELECT money_rank  FROM poker_player  WHERE height = (SELECT MAX(height) FROM poker_player);	poker_player
SELECT AVG(earnings) AS average_earnings FROM poker_players WHERE height > 200;	poker_player
SELECT AVG(earnings) AS average_earnings FROM poker_players WHERE height > 200;	poker_player
SELECT name FROM poker_players ORDER BY earnings DESC;	poker_player
SELECT name FROM poker_players ORDER BY earnings DESC;	poker_player
SELECT nationality, COUNT(*) AS number_of_people FROM players GROUP BY nationality;	poker_player
SELECT nationality, COUNT(*) AS number_of_people FROM players GROUP BY nationality;	poker_player
SELECT nationality, COUNT(*) AS count FROM players GROUP BY nationality ORDER BY count DESC LIMIT 1;	poker_player
SELECT nationality FROM poker_players GROUP BY nationality ORDER BY COUNT(*) DESC LIMIT 1;	poker_player
SELECT nationality FROM poker_players GROUP BY nationality HAVING COUNT(*) >= 2;	poker_player
SELECT nationality FROM poker_players GROUP BY nationality HAVING COUNT(*) >= 2;	poker_player
SELECT name, birth_date FROM poker_player ORDER BY name ASC;	poker_player
SELECT name, birth_date  FROM players  ORDER BY name ASC;	poker_player
SELECT name FROM players WHERE nationality != 'Russia';	poker_player
SELECT name FROM players WHERE country != 'Russia';	poker_player
SELECT name FROM people WHERE id NOT IN (SELECT player_id FROM poker_players);	poker_player
SELECT name FROM players WHERE id NOT IN (SELECT player_id FROM poker_games);	poker_player
SELECT COUNT(DISTINCT nationality) AS distinct_nationalities FROM players;	poker_player
SELECT COUNT(DISTINCT nationality) AS number_of_different_nationalities FROM players;	poker_player
SELECT COUNT(DISTINCT state) AS total_states FROM voters;	voter_1
SELECT contestant_number, contestant_name  FROM contestants  ORDER BY contestant_name DESC;	voter_1
SELECT vote_id, phone_number, state FROM votes;	voter_1
SELECT MAX(area_code) AS max_area_code, MIN(area_code) AS min_area_code FROM voters;	voter_1
SELECT MAX(created_date) AS last_date_created FROM votes WHERE state = 'CA';	voter_1
SELECT name FROM contestants WHERE name != 'Jessie Alloway';	voter_1
SELECT DISTINCT state, create_time FROM votes;	voter_1
SELECT contestant_number, contestant_name FROM votes GROUP BY contestant_number, contestant_name HAVING COUNT(vote_id) >= 2;	voter_1
SELECT contestant_number, contestant_name  FROM contestants  WHERE votes = (SELECT MIN(votes) FROM contestants WHERE votes > 0);	voter_1
SELECT COUNT(*) AS number_of_votes FROM votes WHERE state IN ('NY', 'CA');	voter_1
SELECT COUNT(*) AS contestants_not_voted FROM contestants WHERE id NOT IN (SELECT contestant_id FROM votes);	voter_1
SELECT area_code FROM voters GROUP BY area_code ORDER BY COUNT(*) DESC LIMIT 1;	voter_1
SELECT create_date, state, phone_number  FROM votes  WHERE contestant_name = 'Tabatha Gehling';	voter_1
SELECT DISTINCT area_code FROM votes WHERE contestant IN ('Tabatha Gehling', 'Kelly Clauss') GROUP BY area_code HAVING COUNT(DISTINCT contestant) = 2;	voter_1
SELECT name FROM contestants WHERE name LIKE '%Al%';	voter_1
SELECT country_name  FROM countries  WHERE independence_year > 1950;	world_1
SELECT name FROM nations WHERE founding_year > 1950;	world_1
SELECT COUNT(*)  FROM countries  WHERE government_form = 'Republic';	world_1
SELECT COUNT(*)  FROM countries  WHERE government_type = 'Republic';	world_1
SELECT SUM(surface_area) AS total_surface_area FROM countries WHERE region = 'Caribbean';	world_1
SELECT SUM(surface_area) AS total_surface_area FROM countries WHERE region = 'Caribbean';	world_1
SELECT continent  FROM countries  WHERE country_name = 'Anguilla';	world_1
SELECT continent_name  FROM countries  WHERE country_name = 'Anguilla';	world_1
SELECT region FROM cities WHERE city_name = 'Kabul';	world_1
SELECT region FROM cities WHERE city_name = 'Kabul';	world_1
SELECT language  FROM languages  WHERE country = 'Aruba'  ORDER BY popularity DESC  LIMIT 1;	world_1
SELECT language  FROM countries  WHERE country_name = 'Aruba';	world_1
SELECT population, life_expectancy  FROM countries  WHERE country_name = 'Brazil';	world_1
SELECT population, life_expectancy  FROM countries  WHERE country_name = 'Brazil';	world_1
SELECT region, population FROM countries WHERE name = 'Angola';	world_1
SELECT region, population FROM countries WHERE country_name = 'Angola';	world_1
SELECT AVG(life_expectancy) AS average_life_expectancy FROM countries WHERE region = 'Central Africa';	world_1
SELECT AVG(life_expectancy) AS average_life_expectancy FROM population_data WHERE region = 'Central Africa';	world_1
SELECT country_name  FROM countries  WHERE continent = 'Asia'  ORDER BY life_expectancy ASC  LIMIT 1;	world_1
SELECT name  FROM countries  WHERE region = 'Asia'  ORDER BY life_expectancy ASC  LIMIT 1;	world_1
SELECT SUM(population) AS total_population, MAX(gnp) AS maximum_gnp FROM countries WHERE continent = 'Asia';	world_1
SELECT COUNT(*) AS population, MAX(gnp) AS largest_gnp FROM countries WHERE continent = 'Asia';	world_1
SELECT AVG(life_expectancy) AS average_life_expectancy FROM countries WHERE continent = 'Africa' AND government_type = 'Republic';	world_1
SELECT AVG(life_expectancy) AS average_life_expectancy FROM countries WHERE continent = 'Africa' AND government_type = 'Republic';	world_1
SELECT SUM(surface_area) AS total_surface_area FROM continents WHERE continent_name IN ('Asia', 'Europe');	world_1
SELECT SUM(surface_area) AS total_surface_area FROM countries WHERE continent IN ('Asia', 'Europe');	world_1
SELECT population  FROM districts  WHERE name = 'Gelderland';	world_1
SELECT SUM(population) AS total_population FROM districts WHERE name = 'Gelderland';	world_1
SELECT AVG(gnp) AS average_gnp, SUM(population) AS total_population FROM nations WHERE government = 'US territory';	world_1
SELECT AVG(gnp) AS mean_gnp, SUM(population) AS total_population FROM nations WHERE territory = 'US';	world_1
SELECT COUNT(DISTINCT language) AS unique_languages_count FROM languages;	world_1
SELECT COUNT(DISTINCT language) AS distinct_language_count FROM languages;	world_1
SELECT COUNT(DISTINCT government_type) AS number_of_government_types FROM countries WHERE continent = 'Africa';	world_1
SELECT COUNT(DISTINCT government_form) AS different_government_forms FROM countries WHERE continent = 'Africa';	world_1
SELECT COUNT(*) AS total_languages FROM languages WHERE country = 'Aruba';	world_1
SELECT COUNT(*)  FROM languages  WHERE country = 'Aruba';	world_1
SELECT COUNT(*) AS official_language_count  FROM languages  WHERE country = 'Afghanistan' AND is_official = 1;	world_1
SELECT COUNT(*)  FROM languages  WHERE country = 'Afghanistan' AND is_official = 1;	world_1
SELECT country_name  FROM countries  ORDER BY number_of_languages DESC  LIMIT 1;	world_1
SELECT name  FROM nations  ORDER BY languages_count DESC  LIMIT 1;	world_1
SELECT continent, COUNT(DISTINCT language) AS language_count FROM languages GROUP BY continent ORDER BY language_count DESC LIMIT 1;	world_1
SELECT continent, COUNT(language) AS language_count FROM languages GROUP BY continent ORDER BY language_count DESC LIMIT 1;	world_1
SELECT COUNT(*)  FROM countries  WHERE languages LIKE '%English%' AND languages LIKE '%Dutch%';	world_1
SELECT COUNT(*) AS number_of_nations FROM nations WHERE language IN ('English', 'Dutch') GROUP BY nation_id HAVING COUNT(DISTINCT language) = 2;	world_1
SELECT name  FROM nations  WHERE languages LIKE '%English%' AND languages LIKE '%French%';	world_1
SELECT name  FROM nations  WHERE languages LIKE '%English%' AND languages LIKE '%French%';	world_1
SELECT name  FROM nations  WHERE 'English' IN (SELECT language FROM official_languages WHERE nation_id = nations.id)  AND 'French' IN (SELECT language FROM official_languages WHERE nation_id = nations.id);	world_1
SELECT country_name  FROM countries  WHERE official_languages LIKE '%English%'  AND official_languages LIKE '%French%';	world_1
SELECT COUNT(DISTINCT continent) AS distinct_continents FROM languages WHERE language = 'Chinese';	world_1
SELECT COUNT(DISTINCT continent)  FROM countries  WHERE language = 'Chinese';	world_1
SELECT region  FROM countries  WHERE language IN ('English', 'Dutch');	world_1
SELECT DISTINCT region  FROM countries  WHERE language IN ('Dutch', 'English');	world_1
SELECT country_name  FROM countries  WHERE official_language IN ('English', 'Dutch');	world_1
SELECT country_name  FROM countries  WHERE official_language IN ('English', 'Dutch');	world_1
SELECT language FROM languages WHERE continent = 'Asia' ORDER BY popularity DESC LIMIT 1;	world_1
SELECT language  FROM languages  WHERE region = 'Asia'  GROUP BY language  ORDER BY COUNT(DISTINCT country) DESC  LIMIT 1;	world_1
SELECT language FROM languages WHERE country_id IN (     SELECT country_id     FROM countries     WHERE government_type = 'Republic' ) GROUP BY language HAVING COUNT(DISTINCT country_id) = 1;	world_1
SELECT language FROM languages WHERE country_id IN (     SELECT country_id     FROM countries     WHERE government_type = 'Republic' ) GROUP BY language HAVING COUNT(DISTINCT country_id) = 1;	world_1
SELECT city_name  FROM cities  WHERE language = 'English'  ORDER BY population DESC  LIMIT 1;	world_1
SELECT city_name  FROM cities  WHERE language = 'English'  ORDER BY population DESC  LIMIT 1;	world_1
SELECT name, population, life_expectancy  FROM countries  WHERE continent = 'Asia'  ORDER BY area DESC  LIMIT 1;	world_1
SELECT name, population, life_expectancy  FROM countries  WHERE continent = 'Asia'  ORDER BY area DESC  LIMIT 1;	world_1
SELECT AVG(life_expectancy) AS average_life_expectancy FROM countries WHERE official_language != 'English';	world_1
SELECT AVG(life_expectancy) AS mean_life_expectancy FROM countries WHERE official_language != 'English';	world_1
SELECT SUM(population) AS total_population FROM nations WHERE language != 'English';	world_1
SELECT SUM(population) AS total_population FROM countries WHERE language != 'English';	world_1
SELECT official_language  FROM countries  WHERE head_of_state = 'Beatrix';	world_1
SELECT official_language  FROM countries  WHERE head_of_state = 'Beatrix';	world_1
SELECT COUNT(DISTINCT official_language) AS total_unique_languages FROM countries WHERE year_founded < 1930;	world_1
SELECT COUNT(DISTINCT official_language) AS total_distinct_languages FROM countries WHERE founding_year < 1930;	world_1
SELECT country_name  FROM world  WHERE surface_area > (SELECT MAX(surface_area) FROM world WHERE continent = 'Europe');	world_1
SELECT name  FROM countries  WHERE area > (SELECT MAX(area) FROM countries WHERE continent = 'Europe');	world_1
SELECT country_name  FROM world_1.countries  WHERE continent = 'Africa'  AND population < (SELECT MIN(population) FROM world_1.countries WHERE continent = 'Asia');	world_1
SELECT country_name  FROM world_1.countries  WHERE continent = 'Africa'  AND population < ALL (SELECT population FROM world_1.countries WHERE continent = 'Asia');	world_1
SELECT country_name  FROM world_1.countries  WHERE continent = 'Asia'  AND population > (SELECT MAX(population) FROM world_1.countries WHERE continent = 'Africa');	world_1
SELECT country_name  FROM countries  WHERE continent = 'Asia'  AND population > (SELECT MAX(population) FROM countries WHERE continent = 'Africa');	world_1
SELECT country_code  FROM countries  WHERE language != 'English';	world_1
SELECT country_code  FROM countries  WHERE language != 'English';	world_1
SELECT country_code  FROM countries  WHERE country_id IN (     SELECT country_id      FROM languages      WHERE language != 'English' );	world_1
SELECT DISTINCT country_code  FROM countries  WHERE country_id IN (     SELECT country_id      FROM languages      WHERE language != 'English' );	world_1
SELECT country_code  FROM countries  WHERE speaks_english = 'No' AND government_form != 'Republic';	world_1
SELECT code  FROM countries  WHERE english_speaking = 'No'  AND government NOT LIKE '%Republic%';	world_1
SELECT city_name  FROM cities  WHERE country_id IN (     SELECT country_id      FROM countries      WHERE continent = 'Europe'      AND official_language != 'English' );	world_1
SELECT city_name  FROM cities  WHERE continent = 'Europe' AND official_language != 'English';	world_1
SELECT DISTINCT city FROM cities JOIN countries ON cities.country_id = countries.id WHERE countries.region = 'Asia' AND countries.language = 'Chinese';	world_1
SELECT DISTINCT city_name  FROM cities  WHERE continent = 'Asia' AND official_language = 'Chinese';	world_1
SELECT name, independence_year, surface_area  FROM countries  ORDER BY population ASC  LIMIT 1;	world_1
SELECT name, year_of_independence, surface_area  FROM countries  ORDER BY population ASC  LIMIT 1;	world_1
SELECT population, name, leader  FROM countries  ORDER BY area DESC  LIMIT 1;	world_1
SELECT name, population, head_of_state  FROM countries  ORDER BY area DESC  LIMIT 1;	world_1
SELECT country_name, COUNT(language) AS number_of_languages FROM countries JOIN languages ON countries.country_id = languages.country_id GROUP BY country_name HAVING COUNT(language) >= 3;	world_1
SELECT country_name, languages_spoken FROM countries WHERE languages_spoken > 2;	world_1
SELECT district, COUNT(*) AS city_count FROM cities WHERE population > (SELECT AVG(population) FROM cities) GROUP BY district;	world_1
SELECT district, COUNT(*) AS city_count FROM cities WHERE population > (SELECT AVG(population) FROM cities) GROUP BY district;	world_1
SELECT government_form, SUM(population) AS total_population FROM countries WHERE life_expectancy > 72 GROUP BY government_form;	world_1
SELECT government_form, SUM(population) AS total_population FROM countries WHERE life_expectancy > 72 GROUP BY government_form;	world_1
SELECT continent, AVG(life_expectancy) AS average_life_expectancy, SUM(population) AS total_population FROM countries GROUP BY continent HAVING AVG(life_expectancy) < 72;	world_1
SELECT continent,         SUM(population) AS total_population,         AVG(life_expectancy) AS average_life_expectancy FROM world WHERE life_expectancy < 72 GROUP BY continent;	world_1
SELECT name, area  FROM countries  ORDER BY area DESC  LIMIT 5;	world_1
SELECT name, surface_area  FROM countries  ORDER BY surface_area DESC  LIMIT 5;	world_1
SELECT name  FROM countries  ORDER BY population DESC  LIMIT 3;	world_1
SELECT name  FROM countries  ORDER BY population DESC  LIMIT 3;	world_1
SELECT name  FROM nations  ORDER BY population ASC  LIMIT 3;	world_1
SELECT name  FROM countries  ORDER BY population ASC  LIMIT 3;	world_1
SELECT COUNT(*) FROM countries WHERE continent = 'Asia';	world_1
SELECT COUNT(*) FROM countries WHERE continent = 'Asia';	world_1
SELECT country_name  FROM countries  WHERE continent = 'Europe' AND population = 80000;	world_1
SELECT name  FROM countries  WHERE continent = 'Europe' AND population = 80000;	world_1
SELECT SUM(population) AS total_population, AVG(area) AS average_area FROM countries WHERE continent = 'North America' AND area > 3000;	world_1
SELECT SUM(population) AS total_population, AVG(surface_area) AS average_surface_area FROM countries WHERE continent = 'North America' AND surface_area > 3000;	world_1
SELECT city_name  FROM cities  WHERE population BETWEEN 160000 AND 900000;	world_1
SELECT name FROM cities WHERE population BETWEEN 160000 AND 900000;	world_1
SELECT language FROM languages GROUP BY language ORDER BY COUNT(DISTINCT country_id) DESC LIMIT 1;	world_1
SELECT language FROM languages GROUP BY language ORDER BY COUNT(DISTINCT country_id) DESC LIMIT 1;	world_1
SELECT country, language FROM languages WHERE percentage = (     SELECT MAX(percentage)     FROM languages AS l2     WHERE l2.country = languages.country ) ORDER BY country;	world_1
SELECT country_code, language FROM countries JOIN languages ON countries.id = languages.country_id WHERE languages.percentage = (     SELECT MAX(percentage)     FROM languages AS l     WHERE l.country_id = countries.id );	world_1
SELECT COUNT(*) AS total_countries FROM countries WHERE language = 'Spanish' AND percentage = (SELECT MAX(percentage) FROM countries WHERE language = 'Spanish');	world_1
SELECT COUNT(*)  FROM countries  WHERE language = 'Spanish' AND is_predominantly_spoken = TRUE;	world_1
SELECT country_code  FROM countries  WHERE language = 'Spanish'  ORDER BY percentage_spoken DESC  LIMIT 1;	world_1
SELECT code  FROM countries  WHERE language = 'Spanish' AND is_predominantly_spoken = true;	world_1
SELECT COUNT(*) FROM conductors;	orchestra
SELECT COUNT(*) FROM conductors;	orchestra
SELECT name FROM conductors ORDER BY age ASC;	orchestra
SELECT name FROM conductors ORDER BY age;	orchestra
SELECT name  FROM conductors  WHERE nationality <> 'USA';	orchestra
SELECT name  FROM conductors  WHERE nationality <> 'USA';	orchestra
SELECT record_company  FROM orchestras  ORDER BY year_founded DESC;	orchestra
SELECT record_company  FROM orchestras  ORDER BY year_founded DESC;	orchestra
SELECT AVG(attendance) AS average_attendance FROM shows;	orchestra
SELECT AVG(attendance) AS average_attendance FROM shows;	orchestra
SELECT MAX(share) AS max_share, MIN(share) AS min_share FROM performances WHERE type != 'Live final';	orchestra
SELECT MAX(shares) AS max_shares, MIN(shares) AS min_shares FROM performances WHERE type <> 'Live final';	orchestra
SELECT COUNT(DISTINCT nationality) AS different_nationalities FROM conductors;	orchestra
SELECT COUNT(DISTINCT nationality) AS different_nationalities FROM conductors;	orchestra
SELECT name FROM conductors ORDER BY years_of_work DESC;	orchestra
SELECT name  FROM conductors  ORDER BY years_worked DESC;	orchestra
SELECT conductor_name  FROM conductors  ORDER BY years_of_work DESC  LIMIT 1;	orchestra
SELECT conductor_name  FROM conductors  ORDER BY years_of_experience DESC  LIMIT 1;	orchestra
SELECT conductors.name AS conductor_name, orchestras.name AS orchestra_name FROM conductors JOIN orchestras ON conductors.id = orchestras.conductor_id;	orchestra
SELECT conductors.name AS conductor_name, orchestras.name AS orchestra_name FROM conductors JOIN orchestras ON conductors.id = orchestras.conductor_id;	orchestra
SELECT c.name FROM conductors c JOIN orchestras o ON c.id = o.conductor_id GROUP BY c.id, c.name HAVING COUNT(o.id) > 1;	orchestra
SELECT DISTINCT c.name FROM conductors c JOIN orchestras o ON c.id = o.conductor_id GROUP BY c.id, c.name HAVING COUNT(DISTINCT o.id) > 1;	orchestra
SELECT conductor_name FROM conductors ORDER BY COUNT(orchestra_id) DESC LIMIT 1;	orchestra
SELECT conductor_name FROM conductors WHERE conductor_id = (     SELECT conductor_id     FROM orchestras     GROUP BY conductor_id     ORDER BY COUNT(orch_id) DESC     LIMIT 1 );	orchestra
SELECT DISTINCT c.name FROM conductors c JOIN orchestras o ON c.id = o.conductor_id WHERE o.founded_year > 2008;	orchestra
SELECT DISTINCT c.name FROM conductors c JOIN orchestras o ON c.id = o.conductor_id WHERE o.founded_year > 2008;	orchestra
SELECT record_company, COUNT(*) AS number_of_orchestras FROM orchestras GROUP BY record_company;	orchestra
SELECT record_company, COUNT(*) AS orchestra_count FROM orchestras GROUP BY record_company;	orchestra
SELECT record_format  FROM orchestras  GROUP BY record_format  ORDER BY COUNT(*) ASC;	orchestra
SELECT record_format, COUNT(*) AS frequency FROM orchestras GROUP BY record_format ORDER BY frequency DESC;	orchestra
SELECT record_company FROM orchestras GROUP BY record_company ORDER BY COUNT(*) DESC LIMIT 1;	orchestra
SELECT record_company, COUNT(*) AS orchestra_count FROM orchestras GROUP BY record_company ORDER BY orchestra_count DESC LIMIT 1;	orchestra
SELECT name  FROM orchestras  WHERE id NOT IN (SELECT orchestra_id FROM performances);	orchestra
SELECT o.name  FROM orchestras o  LEFT JOIN performances p ON o.id = p.orchestra_id  WHERE p.id IS NULL;	orchestra
SELECT DISTINCT rc.name FROM orchestras o JOIN record_companies rc ON o.record_company_id = rc.id WHERE o.founded_year < 2003 INTERSECT SELECT DISTINCT rc.name FROM orchestras o JOIN record_companies rc ON o.record_company_id = rc.id WHERE o.founded_year > 2003;	orchestra
SELECT DISTINCT rc.name FROM orchestras o JOIN recordings r ON o.id = r.orchestra_id JOIN record_companies rc ON r.record_company_id = rc.id WHERE o.founded < 2003 AND o.id IN (SELECT o2.id FROM orchestras o2 WHERE o2.founded > 2003);	orchestra
SELECT COUNT(*)  FROM orchestras  WHERE record_format IN ('CD', 'DVD');	orchestra
SELECT COUNT(*)  FROM orchestras  WHERE record_format IN ('CD', 'DVD');	orchestra
SELECT DISTINCT year_founded FROM orchestras WHERE id IN (     SELECT orchestra_id     FROM performances     GROUP BY orchestra_id     HAVING COUNT(*) > 1 );	orchestra
SELECT year_founded  FROM orchestras  WHERE id IN (     SELECT orchestra_id      FROM performances      GROUP BY orchestra_id      HAVING COUNT(*) > 1 );	orchestra
SELECT COUNT(*) AS high_schoolers_count  FROM students  WHERE grade_level = 'High School';	network_1
SELECT COUNT(*) AS high_schooler_count FROM students WHERE grade_level = 'high school';	network_1
SELECT name, grade FROM high_schoolers;	network_1
SELECT name, grade FROM students WHERE school_level = 'high school';	network_1
SELECT grade FROM network_1.high_schoolers;	network_1
SELECT student_id, grade  FROM high_schoolers;	network_1
SELECT grade FROM students WHERE name = 'Kyle';	network_1
SELECT grade FROM students WHERE name = 'Kyle' AND school_level = 'high school';	network_1
SELECT name FROM students WHERE grade = 10 AND school_level = 'high school';	network_1
SELECT name FROM students WHERE grade = 10 AND school_level = 'high school';	network_1
SELECT id FROM high_schoolers WHERE name = 'Kyle';	network_1
SELECT id FROM users WHERE name = 'Kyle';	network_1
SELECT COUNT(*)  FROM students  WHERE grade IN (9, 10) AND school_level = 'high school';	network_1
SELECT COUNT(*)  FROM students  WHERE grade IN (9, 10) AND school_level = 'high school';	network_1
SELECT grade, COUNT(*) AS number_of_high_schoolers FROM students WHERE school_level = 'high school' GROUP BY grade;	network_1
SELECT grade, COUNT(*) AS number_of_high_schoolers FROM students WHERE school_level = 'high school' GROUP BY grade;	network_1
SELECT grade, COUNT(*) AS high_schooler_count FROM students WHERE school_level = 'high school' GROUP BY grade ORDER BY high_schooler_count DESC LIMIT 1;	network_1
SELECT grade FROM students WHERE school_type = 'high school' GROUP BY grade ORDER BY COUNT(*) DESC LIMIT 1;	network_1
SELECT grade, COUNT(student_id) AS student_count FROM students GROUP BY grade HAVING COUNT(student_id) >= 4;	network_1
SELECT grade FROM high_schoolers GROUP BY grade HAVING COUNT(*) >= 4;	network_1
SELECT student_id, COUNT(friend_id) AS number_of_friends FROM friendships GROUP BY student_id;	network_1
SELECT student_id, COUNT(friend_id) AS number_of_friends FROM friendships GROUP BY student_id;	network_1
SELECT student_name, number_of_friends  FROM students  WHERE school_level = 'high school';	network_1
SELECT name, COUNT(friend_id) AS number_of_friends FROM high_schoolers LEFT JOIN friendships ON high_schoolers.id = friendships.student_id GROUP BY high_schoolers.id, high_schoolers.name;	network_1
SELECT name  FROM students  WHERE grade_level = 'high school'  ORDER BY friend_count DESC  LIMIT 1;	network_1
SELECT student_name FROM high_school_students ORDER BY friend_count DESC LIMIT 1;	network_1
SELECT name  FROM students  WHERE grade_level = 'high school'  AND (SELECT COUNT(*) FROM friendships WHERE friendships.student_id = students.id) >= 3;	network_1
SELECT name  FROM students  WHERE grade_level = 'high school'  AND (SELECT COUNT(*) FROM friendships WHERE friendships.student_id = students.id) >= 3;	network_1
SELECT friend_name  FROM friendships  WHERE student_name = 'Kyle' AND grade_level = 'high school';	network_1
SELECT friend_name  FROM friends  WHERE student_name = 'Kyle' AND school_level = 'high school';	network_1
SELECT COUNT(*) AS friend_count FROM friends WHERE student_name = 'Kyle' AND school_level = 'high school';	network_1
SELECT COUNT(*) AS friend_count FROM friends WHERE user_id = (SELECT id FROM users WHERE name = 'Kyle');	network_1
SELECT id FROM students WHERE id NOT IN (SELECT student_id FROM friendships);	network_1
SELECT id  FROM students  WHERE grade_level = 'high school' AND id NOT IN (SELECT student_id FROM friendships);	network_1
SELECT name  FROM students  WHERE school_level = 'high school'  AND id NOT IN (SELECT student_id FROM friendships);	network_1
SELECT name FROM students WHERE id NOT IN (SELECT student_id FROM friendships);	network_1
SELECT hs.id  FROM high_schoolers hs  WHERE hs.id IN (SELECT friend_id FROM friendships)  AND hs.id IN (SELECT liked_id FROM likes);	network_1
SELECT DISTINCT s.id FROM students s JOIN friendships f ON s.id = f.student_id JOIN likes l ON s.id = l.student_id;	network_1
SELECT DISTINCT s.name FROM students s JOIN friendships f ON s.id = f.student_id JOIN likes l ON s.id = l.liked_student_id;	network_1
SELECT DISTINCT students.name FROM students JOIN friendships ON students.id = friendships.student_id JOIN likes ON students.id = likes.student_id WHERE students.grade_level = 'high school';	network_1
SELECT student_id, COUNT(likes) AS like_count FROM network_1 GROUP BY student_id;	network_1
SELECT student_id, COUNT(like_id) AS total_likes FROM likes GROUP BY student_id;	network_1
SELECT name, COUNT(like_id) AS number_of_likes FROM students JOIN likes ON students.id = likes.student_id WHERE students.grade_level = 'high school' GROUP BY name;	network_1
SELECT student_name, COUNT(like_id) AS number_of_likes FROM high_schoolers JOIN likes ON high_schoolers.student_id = likes.student_id GROUP BY student_name HAVING COUNT(like_id) > 0;	network_1
SELECT name  FROM high_schoolers  ORDER BY likes DESC  LIMIT 1;	network_1
SELECT student_name  FROM students  ORDER BY likes DESC  LIMIT 1;	network_1
SELECT student_name  FROM students  WHERE likes >= 2;	network_1
SELECT student_name  FROM students  WHERE likes_count >= 2;	network_1
SELECT s.name  FROM students s  WHERE s.grade > 5  AND (SELECT COUNT(*) FROM friends f WHERE f.student_id = s.id) >= 2;	network_1
SELECT student_name  FROM students  WHERE grade > 5  AND (SELECT COUNT(*) FROM friendships WHERE friendships.student_id = students.id) >= 2  AND school_level = 'high school';	network_1
SELECT likes FROM users WHERE name = 'Kyle';	network_1
SELECT likes  FROM students  WHERE name = 'Kyle' AND grade_level = 'high school';	network_1
SELECT AVG(grade) AS average_grade FROM students WHERE student_id IN (SELECT DISTINCT student_id FROM friendships);	network_1
SELECT AVG(grade) AS average_grade FROM students WHERE student_id IN (SELECT DISTINCT student_id FROM friendships);	network_1
SELECT MIN(grade)  FROM students  WHERE student_id NOT IN (SELECT DISTINCT student_id FROM friendships);	network_1
SELECT MIN(grade) AS lowest_grade FROM students WHERE student_id NOT IN (SELECT DISTINCT student_id FROM friendships);	network_1
SELECT DISTINCT state  FROM dog_kennels  WHERE owner = 'yes' AND professional = 'yes';	dog_kennels
SELECT DISTINCT state FROM owners WHERE state IN (SELECT state FROM professionals);	dog_kennels
SELECT AVG(age) AS average_age FROM dogs WHERE id IN (SELECT dog_id FROM treatments);	dog_kennels
SELECT AVG(age) AS average_age FROM dogs WHERE treatment_status = 'treated';	dog_kennels
SELECT id, last_name, cell_phone FROM professionals WHERE state = 'Indiana' OR treatment_count > 2;	dog_kennels
SELECT id, last_name, cell_phone  FROM professionals  WHERE state = 'Indiana' OR (SELECT COUNT(*) FROM treatments WHERE treatments.professional_id = professionals.id) > 2;	dog_kennels
SELECT dog_name  FROM dogs  WHERE treatment_cost <= 1000;	dog_kennels
SELECT d.name FROM dogs d JOIN owners o ON d.owner_id = o.id WHERE o.treatment_cost <= 1000;	dog_kennels
SELECT DISTINCT first_name FROM professionals WHERE first_name NOT IN (SELECT DISTINCT dog_name FROM dogs);	dog_kennels
SELECT DISTINCT first_name FROM professionals WHERE first_name NOT IN (SELECT DISTINCT dog_name FROM dogs);	dog_kennels
SELECT p.id, p.role, p.email FROM professionals p LEFT JOIN treatments t ON p.id = t.professional_id WHERE t.treatment_id IS NULL;	dog_kennels
SELECT id, role, email  FROM professionals  WHERE id NOT IN (SELECT DISTINCT professional_id FROM treatments);	dog_kennels
SELECT owner_id, first_name, last_name FROM owners WHERE owner_id = (     SELECT owner_id     FROM dogs     GROUP BY owner_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	dog_kennels
SELECT owner_id, first_name, last_name FROM owners WHERE owner_id = (     SELECT owner_id     FROM dogs     GROUP BY owner_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	dog_kennels
SELECT professional_id, role, first_name FROM professionals WHERE professional_id IN (     SELECT professional_id     FROM treatments     GROUP BY professional_id     HAVING COUNT(*) >= 2 );	dog_kennels
SELECT p.id, p.role, p.first_name FROM professionals p JOIN treatments t ON p.id = t.professional_id GROUP BY p.id, p.role, p.first_name HAVING COUNT(t.id) >= 2;	dog_kennels
SELECT breed_name  FROM dogs  GROUP BY breed_name  ORDER BY COUNT(*) DESC  LIMIT 1;	dog_kennels
SELECT breed, COUNT(*) AS breed_count FROM dogs GROUP BY breed ORDER BY breed_count DESC LIMIT 1;	dog_kennels
SELECT owner_id, last_name FROM owners WHERE owner_id IN (     SELECT owner_id     FROM treatments     GROUP BY owner_id     ORDER BY SUM(cost) DESC     LIMIT 1 );	dog_kennels
SELECT owner_id, last_name FROM owners WHERE owner_id = (     SELECT owner_id     FROM treatments     GROUP BY owner_id     ORDER BY SUM(cost) DESC     LIMIT 1 );	dog_kennels
SELECT description  FROM treatment_types  ORDER BY cost ASC  LIMIT 1;	dog_kennels
SELECT description  FROM treatment_types  ORDER BY total_cost ASC  LIMIT 1;	dog_kennels
SELECT owner_id, zip_code FROM owners WHERE owner_id = (     SELECT owner_id     FROM payments     GROUP BY owner_id     ORDER BY SUM(amount) DESC     LIMIT 1 );	dog_kennels
SELECT owner_id, zip_code FROM owners WHERE owner_id = (     SELECT owner_id     FROM expenses     GROUP BY owner_id     ORDER BY SUM(amount) DESC     LIMIT 1 );	dog_kennels
SELECT professional_id, cell_phone FROM treatments GROUP BY professional_id, cell_phone HAVING COUNT(DISTINCT treatment_type) >= 2;	dog_kennels
SELECT p.id, p.cell_phone FROM professionals p JOIN treatments t ON p.id = t.professional_id GROUP BY p.id, p.cell_phone HAVING COUNT(DISTINCT t.treatment_type) >= 2;	dog_kennels
SELECT first_name, last_name  FROM professionals  WHERE treatment_cost < (SELECT AVG(treatment_cost) FROM treatments);	dog_kennels
SELECT p.first_name, p.last_name FROM professionals p JOIN treatments t ON p.id = t.professional_id WHERE t.cost < (SELECT AVG(cost) FROM treatments);	dog_kennels
SELECT treatment.date, professional.first_name FROM treatment JOIN professional ON treatment.professional_id = professional.id;	dog_kennels
SELECT treatment.date, professional.first_name FROM treatment JOIN professional ON treatment.professional_id = professional.id;	dog_kennels
SELECT treatment_cost, treatment_type_description  FROM treatments;	dog_kennels
SELECT cost, treatment_type_description  FROM treatments;	dog_kennels
SELECT owners.first_name, owners.last_name, dogs.size FROM owners JOIN dogs ON owners.id = dogs.owner_id;	dog_kennels
SELECT owners.first_name, owners.last_name, dogs.size FROM owners JOIN dogs ON owners.id = dogs.owner_id;	dog_kennels
SELECT owners.first_name, dogs.name FROM owners JOIN dogs ON owners.id = dogs.owner_id;	dog_kennels
SELECT owners.first_name, dogs.name  FROM owners  JOIN dogs ON owners.id = dogs.owner_id;	dog_kennels
SELECT d.name, t.treatment_date FROM dogs d JOIN treatments t ON d.id = t.dog_id WHERE d.breed = (SELECT breed                  FROM dogs                  GROUP BY breed                  ORDER BY COUNT(*) ASC                  LIMIT 1);	dog_kennels
SELECT d.name, t.treatment_date FROM dogs d JOIN treatments t ON d.id = t.dog_id WHERE d.breed IN (     SELECT breed     FROM dogs     GROUP BY breed     ORDER BY COUNT(*) ASC     LIMIT 1 );	dog_kennels
SELECT owners.first_name, dogs.name FROM owners JOIN dogs ON owners.id = dogs.owner_id WHERE owners.state = 'Virginia';	dog_kennels
SELECT owners.first_name, dogs.name FROM owners JOIN dogs ON owners.id = dogs.owner_id WHERE owners.state = 'Virginia';	dog_kennels
SELECT arriving_date, departing_date  FROM dogs  WHERE treatment IS NOT NULL;	dog_kennels
SELECT arriving_date, departing_date  FROM dogs  WHERE treatment_received = TRUE;	dog_kennels
SELECT owner_last_name  FROM dogs  JOIN owners ON dogs.owner_id = owners.id  ORDER BY dogs.age DESC  LIMIT 1;	dog_kennels
SELECT owner_last_name  FROM dogs  ORDER BY age ASC  LIMIT 1;	dog_kennels
SELECT email  FROM professionals  WHERE state IN ('Hawaii', 'Wisconsin');	dog_kennels
SELECT email  FROM professionals  WHERE state IN ('Hawaii', 'Wisconsin');	dog_kennels
SELECT arriving_date, departing_date FROM dogs;	dog_kennels
SELECT arrival_date, departure_date FROM dogs;	dog_kennels
SELECT COUNT(*) AS total_dogs_treated FROM treatments;	dog_kennels
SELECT COUNT(*) AS number_of_dogs FROM treatments WHERE treatment_status = 'completed';	dog_kennels
SELECT COUNT(DISTINCT professional_id)  FROM treatments  WHERE treatment_type IS NOT NULL;	dog_kennels
SELECT COUNT(DISTINCT professional_id)  FROM treatments  WHERE animal_type = 'dog';	dog_kennels
SELECT role, street, city, state  FROM professionals  WHERE city LIKE '%West%';	dog_kennels
SELECT role, street, city, state  FROM professionals  WHERE city LIKE '%West%';	dog_kennels
SELECT o.first_name, o.last_name, o.email FROM owners o JOIN states s ON o.state_id = s.id WHERE s.name LIKE '%North%';	dog_kennels
SELECT first_name, last_name, email  FROM owners  WHERE state LIKE '%North%';	dog_kennels
SELECT COUNT(*)  FROM dogs  WHERE age < (SELECT AVG(age) FROM dogs);	dog_kennels
SELECT COUNT(*)  FROM dogs  WHERE age < (SELECT AVG(age) FROM dogs);	dog_kennels
SELECT cost  FROM treatments  ORDER BY treatment_date DESC  LIMIT 1;	dog_kennels
SELECT cost  FROM treatments  ORDER BY treatment_date DESC  LIMIT 1;	dog_kennels
SELECT COUNT(*) AS dogs_without_treatment FROM dogs WHERE treatment_id IS NULL;	dog_kennels
SELECT COUNT(*) AS number_of_dogs_without_treatment FROM dogs WHERE id NOT IN (SELECT dog_id FROM treatments);	dog_kennels
SELECT COUNT(*) AS owner_count FROM owners WHERE owner_id NOT IN (SELECT owner_id FROM dogs);	dog_kennels
SELECT COUNT(DISTINCT owner_id)  FROM owners  WHERE owner_id NOT IN (SELECT DISTINCT owner_id FROM dogs);	dog_kennels
SELECT COUNT(*)  FROM professionals  WHERE id NOT IN (SELECT DISTINCT professional_id FROM treatments);	dog_kennels
SELECT COUNT(*)  FROM professionals  WHERE id NOT IN (SELECT DISTINCT professional_id FROM treatments);	dog_kennels
SELECT dog_name, age, weight  FROM dogs  WHERE abandoned = 1;	dog_kennels
SELECT dog_name, age, weight  FROM dogs  WHERE abandoned = 1;	dog_kennels
SELECT AVG(age) AS average_age FROM dogs;	dog_kennels
SELECT AVG(age) AS average_age FROM dogs;	dog_kennels
SELECT MAX(age) AS oldest_dog_age FROM dogs;	dog_kennels
SELECT MAX(age) AS oldest_dog_age FROM dogs;	dog_kennels
SELECT charge_type, amount FROM charges;	dog_kennels
SELECT charge_type, amount FROM charges;	dog_kennels
SELECT MAX(cost) AS most_expensive_charge FROM charge_types;	dog_kennels
SELECT MAX(charge_amount) AS most_expensive_charge FROM charge_types;	dog_kennels
SELECT email, cell_phone, home_phone FROM professionals;	dog_kennels
SELECT email, cell_phone, home_phone FROM professionals;	dog_kennels
SELECT DISTINCT breed_type, size_type  FROM dog_breeds  JOIN dog_sizes ON dog_breeds.size_id = dog_sizes.size_id;	dog_kennels
SELECT DISTINCT breed_type, size_type  FROM dogs;	dog_kennels
SELECT professionals.first_name, treatments.description FROM professionals JOIN treatments ON professionals.id = treatments.professional_id;	dog_kennels
SELECT professionals.first_name, treatments.description FROM professionals JOIN treatments ON professionals.id = treatments.professional_id;	dog_kennels
SELECT COUNT(*) FROM singers;	singer
SELECT COUNT(*) AS singer_count FROM singers;	singer
SELECT name FROM singers ORDER BY net_worth ASC;	singer
SELECT name FROM singers ORDER BY net_worth ASC;	singer
SELECT birth_year, citizenship FROM singers;	singer
SELECT birth_year, citizenship FROM singers;	singer
SELECT name FROM singers WHERE citizenship != 'France';	singer
SELECT name FROM singers WHERE citizenship != 'French';	singer
SELECT name FROM singer WHERE birth_year IN (1948, 1949);	singer
SELECT name FROM singers WHERE birth_year IN (1948, 1949);	singer
SELECT name FROM singer ORDER BY net_worth DESC LIMIT 1;	singer
SELECT name FROM singer ORDER BY net_worth DESC LIMIT 1;	singer
SELECT citizenship, COUNT(*) AS number_of_singers FROM singers GROUP BY citizenship;	singer
SELECT citizenship, COUNT(*) AS number_of_singers FROM singers GROUP BY citizenship;	singer
SELECT citizenship, COUNT(*) AS count FROM singers GROUP BY citizenship ORDER BY count DESC LIMIT 1;	singer
SELECT citizenship, COUNT(*) AS count FROM singers GROUP BY citizenship ORDER BY count DESC LIMIT 1;	singer
SELECT citizenship, MAX(net_worth) AS max_net_worth FROM singers GROUP BY citizenship;	singer
SELECT citizenship, MAX(net_worth) AS max_net_worth FROM singer GROUP BY citizenship;	singer
SELECT song_title, singer_name FROM songs JOIN singers ON songs.singer_id = singers.id;	singer
SELECT song_title, singer_name FROM songs JOIN singers ON songs.singer_id = singers.id;	singer
SELECT DISTINCT s.name FROM singers s JOIN songs so ON s.id = so.singer_id WHERE so.sales > 300000;	singer
SELECT DISTINCT name FROM singers WHERE sales > 300000;	singer
SELECT singer_name  FROM singers  WHERE singer_id IN (     SELECT singer_id      FROM songs      GROUP BY singer_id      HAVING COUNT(song_id) > 1 );	singer
SELECT singer_name  FROM singers  WHERE singer_id IN (     SELECT singer_id      FROM songs      GROUP BY singer_id      HAVING COUNT(song_id) > 1 );	singer
SELECT singer_name, SUM(sales) AS total_sales FROM songs GROUP BY singer_name;	singer
SELECT singer_name, SUM(sales) AS total_sales FROM songs GROUP BY singer_name;	singer
SELECT name FROM singers WHERE id NOT IN (SELECT DISTINCT singer_id FROM songs);	singer
SELECT sname  FROM singer  WHERE sid NOT IN (SELECT DISTINCT sid FROM song);	singer
SELECT DISTINCT citizenship  FROM singer  WHERE birth_year < 1945 OR birth_year > 1955;	singer
SELECT DISTINCT citizenship FROM singer WHERE birth_year < 1945 OR birth_year > 1955 GROUP BY citizenship HAVING COUNT(DISTINCT birth_year) > 1;	singer
SELECT COUNT(*) AS total_available_features  FROM features  WHERE available = true;	real_estate_properties
SELECT feature_type_name  FROM features  WHERE feature_name = 'AirCon';	real_estate_properties
SELECT property_type_description  FROM properties  WHERE property_code = 'that code';	real_estate_properties
SELECT name  FROM properties  WHERE (type = 'house' OR type = 'apartment') AND rooms > 1;	real_estate_properties
