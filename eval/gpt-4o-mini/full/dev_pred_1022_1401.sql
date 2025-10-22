SELECT COUNT(*) AS NumberOfSingers FROM singer;	concert_singer
SELECT COUNT(*) AS total_singers FROM singer;	concert_singer
SELECT Name, Country, Age  FROM singer  ORDER BY Age DESC;	concert_singer
SELECT Name, Country, Age  FROM singer  ORDER BY Age DESC;	concert_singer
SELECT AVG(Age) AS Average_Age, MIN(Age) AS Minimum_Age, MAX(Age) AS Maximum_Age FROM singer WHERE Country = 'France';	concert_singer
SELECT AVG(Age) AS Average_Age, MIN(Age) AS Minimum_Age, MAX(Age) AS Maximum_Age FROM singer WHERE Country = 'France';	concert_singer
SELECT Song_Name, Song_release_year  FROM singer  WHERE Age = (SELECT MIN(Age) FROM singer);	concert_singer
SELECT Song_Name, Song_release_year FROM singer WHERE Age = (SELECT MAX(Age) FROM singer);	concert_singer
SELECT DISTINCT Country  FROM singer  WHERE Age > 20;	concert_singer
SELECT DISTINCT Country  FROM singer  WHERE Age > 20;	concert_singer
SELECT Country, COUNT(Singer_ID) AS Number_of_Singers FROM singer GROUP BY Country;	concert_singer
SELECT Country, COUNT(*) AS Number_of_Singers FROM singer GROUP BY Country;	concert_singer
SELECT DISTINCT Song_Name  FROM singer  WHERE Age > (SELECT AVG(Age) FROM singer);	concert_singer
SELECT DISTINCT s.Song_Name FROM singer s WHERE s.Age > (SELECT AVG(Age) FROM singer);	concert_singer
SELECT Location, Name  FROM stadium  WHERE Capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT Location, Name  FROM stadium  WHERE Capacity BETWEEN 5000 AND 10000;	concert_singer
SELECT MAX(Capacity) AS Max_Capacity, AVG(Capacity) AS Average_Capacity FROM stadium;	concert_singer
SELECT AVG(Capacity) AS Average_Capacity, MAX(Capacity) AS Maximum_Capacity FROM stadium;	concert_singer
SELECT Name, Capacity  FROM stadium  WHERE Average = (SELECT MAX(Average) FROM stadium);	concert_singer
SELECT Name, Capacity  FROM stadium  WHERE Average = (SELECT MAX(Average) FROM stadium);	concert_singer
SELECT COUNT(*) AS NumberOfConcerts FROM concert WHERE Year IN ('2014', '2015');	concert_singer
SELECT COUNT(*) AS NumberOfConcerts FROM concert WHERE Year IN ('2014', '2015');	concert_singer
SELECT s.Name AS Stadium_Name, COUNT(c.concert_ID) AS Number_of_Concerts FROM stadium s LEFT JOIN concert c ON s.Stadium_ID = c.Stadium_ID GROUP BY s.Name;	concert_singer
SELECT s.Name AS Stadium_Name, COUNT(c.concert_ID) AS Number_of_Concerts FROM stadium s LEFT JOIN concert c ON s.Stadium_ID = c.Stadium_ID GROUP BY s.Stadium_ID, s.Name;	concert_singer
SELECT s.Name AS Stadium_Name, s.Capacity FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year >= '2014' GROUP BY s.Stadium_ID, s.Name, s.Capacity ORDER BY COUNT(c.concert_ID) DESC LIMIT 1;	concert_singer
SELECT s.Name, s.Capacity FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year > 2013 GROUP BY s.Stadium_ID, s.Name, s.Capacity ORDER BY COUNT(c.concert_ID) DESC LIMIT 1;	concert_singer
SELECT Year, COUNT(*) AS NumberOfConcerts FROM concert GROUP BY Year ORDER BY NumberOfConcerts DESC LIMIT 1;	concert_singer
SELECT Year, COUNT(*) AS concert_count FROM concert GROUP BY Year ORDER BY concert_count DESC LIMIT 1;	concert_singer
SELECT Name  FROM stadium  WHERE Stadium_ID NOT IN (SELECT DISTINCT Stadium_ID FROM concert);	concert_singer
SELECT Name  FROM stadium  WHERE Stadium_ID NOT IN (SELECT Stadium_ID FROM concert);	concert_singer
SELECT DISTINCT Country FROM singer WHERE Age > 40 OR Age < 30;	concert_singer
SELECT Name  FROM stadium  WHERE Stadium_ID NOT IN (SELECT Stadium_ID FROM concert WHERE Year = '2014');	concert_singer
SELECT Name  FROM stadium  WHERE Stadium_ID NOT IN (     SELECT Stadium_ID      FROM concert      WHERE Year = '2014' );	concert_singer
SELECT c.concert_Name, c.Theme, COUNT(sic.Singer_ID) AS Number_of_Singers FROM concert c LEFT JOIN singer_in_concert sic ON c.concert_ID = sic.concert_ID GROUP BY c.concert_Name, c.Theme;	concert_singer
SELECT c.concert_Name, c.Theme, COUNT(sic.Singer_ID) AS number_of_singers FROM concert c LEFT JOIN singer_in_concert sic ON c.concert_ID = sic.concert_ID GROUP BY c.concert_Name, c.Theme;	concert_singer
SELECT s.Name, COUNT(sic.concert_ID) AS Number_of_Concerts FROM singer s LEFT JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID GROUP BY s.Name;	concert_singer
SELECT s.Name, COUNT(sic.concert_ID) AS Number_of_Concerts FROM singer s LEFT JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID GROUP BY s.Name;	concert_singer
SELECT DISTINCT s.Name FROM singer s JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID JOIN concert c ON sic.concert_ID = c.concert_ID WHERE c.Year = '2014';	concert_singer
SELECT DISTINCT s.Name FROM singer s JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID JOIN concert c ON sic.concert_ID = c.concert_ID WHERE c.Year = '2014';	concert_singer
SELECT Name, Country  FROM singer  WHERE Song_Name LIKE '%Hey%';	concert_singer
SELECT Name, Country FROM singer WHERE Song_Name LIKE '%Hey%';	concert_singer
SELECT DISTINCT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year IN ('2014', '2015') GROUP BY s.Stadium_ID, s.Name, s.Location HAVING COUNT(DISTINCT c.Year) = 2;	concert_singer
SELECT DISTINCT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year IN ('2014', '2015') GROUP BY s.Stadium_ID, s.Name, s.Location HAVING COUNT(DISTINCT c.Year) = 2;	concert_singer
SELECT COUNT(*) AS Number_of_Concerts FROM concert WHERE Stadium_ID = (     SELECT Stadium_ID     FROM stadium     ORDER BY Capacity DESC     LIMIT 1 );	concert_singer
SELECT COUNT(*) AS Number_of_Concerts FROM concert WHERE Stadium_ID = (     SELECT Stadium_ID     FROM stadium     ORDER BY Capacity DESC     LIMIT 1 );	concert_singer
SELECT COUNT(*)  FROM Pets  WHERE weight > 10;	pets_1
SELECT COUNT(*)  FROM Pets  WHERE weight > 10;	pets_1
SELECT weight  FROM Pets  WHERE PetType = 'dog'  ORDER BY pet_age ASC  LIMIT 1;	pets_1
SELECT weight  FROM Pets  WHERE PetType = 'dog'  ORDER BY pet_age ASC  LIMIT 1;	pets_1
SELECT PetType, MAX(weight) AS MaxWeight FROM Pets GROUP BY PetType;	pets_1
SELECT PetType, MAX(weight) AS max_weight FROM Pets GROUP BY PetType;	pets_1
SELECT COUNT(Has_Pet.PetID) AS NumberOfPets FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID WHERE Student.Age > 20;	pets_1
SELECT COUNT(*) AS NumberOfPets FROM Has_Pet HP JOIN Student S ON HP.StuID = S.StuID WHERE S.Age > 20;	pets_1
SELECT COUNT(*) AS NumberOfDogs FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID JOIN Pets p ON hp.PetID = p.PetID WHERE s.Sex = 'F' AND p.PetType = 'dog';	pets_1
SELECT COUNT(*)  FROM Student s  JOIN Has_Pet hp ON s.StuID = hp.StuID  JOIN Pets p ON hp.PetID = p.PetID  WHERE s.Sex = 'Female' AND p.PetType = 'Dog';	pets_1
SELECT COUNT(DISTINCT PetType) AS distinct_pet_types FROM Pets;	pets_1
SELECT COUNT(DISTINCT PetType) AS DifferentPetTypes FROM Pets;	pets_1
SELECT DISTINCT Student.Fname FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE Pets.PetType IN ('cat', 'dog');	pets_1
SELECT DISTINCT Student.Fname FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE Pets.PetType IN ('cat', 'dog');	pets_1
SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID JOIN Pets p ON hp.PetID = p.PetID WHERE s.StuID IN (     SELECT hp1.StuID     FROM Has_Pet hp1     JOIN Pets p1 ON hp1.PetID = p1.PetID     WHERE p1.PetType = 'cat' ) AND s.StuID IN (     SELECT hp2.StuID     FROM Has_Pet hp2     JOIN Pets p2 ON hp2.PetID = p2.PetID     WHERE p2.PetType = 'dog' );	pets_1
SELECT DISTINCT S.Fname FROM Student S JOIN Has_Pet HP ON S.StuID = HP.StuID JOIN Pets P ON HP.PetID = P.PetID WHERE S.StuID IN (     SELECT HP1.StuID     FROM Has_Pet HP1     JOIN Pets P1 ON HP1.PetID = P1.PetID     WHERE P1.PetType = 'cat' ) AND S.StuID IN (     SELECT HP2.StuID     FROM Has_Pet HP2     JOIN Pets P2 ON HP2.PetID = P2.PetID     WHERE P2.PetType = 'dog' );	pets_1
SELECT Major, Age  FROM Student  WHERE StuID NOT IN (     SELECT StuID      FROM Has_Pet      JOIN Pets ON Has_Pet.PetID = Pets.PetID      WHERE Pets.PetType = 'cat' );	pets_1
SELECT DISTINCT S.Major, S.Age FROM Student S WHERE S.StuID NOT IN (     SELECT HP.StuID     FROM Has_Pet HP     JOIN Pets P ON HP.PetID = P.PetID     WHERE P.PetType = 'cat' );	pets_1
SELECT DISTINCT s.StuID FROM Student s LEFT JOIN Has_Pet hp ON s.StuID = hp.StuID LEFT JOIN Pets p ON hp.PetID = p.PetID WHERE p.PetType <> 'cat' OR p.PetType IS NULL;	pets_1
SELECT s.StuID FROM Student s WHERE s.StuID NOT IN (     SELECT hp.StuID     FROM Has_Pet hp     JOIN Pets p ON hp.PetID = p.PetID     WHERE p.PetType = 'cat' );	pets_1
SELECT S.Fname, S.Age FROM Student S JOIN Has_Pet HP ON S.StuID = HP.StuID JOIN Pets P ON HP.PetID = P.PetID WHERE P.PetType = 'dog' AND S.StuID NOT IN (     SELECT HP2.StuID     FROM Has_Pet HP2     JOIN Pets P2 ON HP2.PetID = P2.PetID     WHERE P2.PetType = 'cat' );	pets_1
SELECT DISTINCT S.Fname FROM Student S JOIN Has_Pet HP ON S.StuID = HP.StuID JOIN Pets P ON HP.PetID = P.PetID WHERE P.PetType = 'dog' AND S.StuID NOT IN (     SELECT HP2.StuID     FROM Has_Pet HP2     JOIN Pets P2 ON HP2.PetID = P2.PetID     WHERE P2.PetType = 'cat' );	pets_1
SELECT PetType, weight  FROM Pets  WHERE pet_age = (SELECT MIN(pet_age) FROM Pets);	pets_1
SELECT PetType, weight  FROM Pets  WHERE pet_age = (SELECT MIN(pet_age) FROM Pets);	pets_1
SELECT PetID, weight  FROM Pets  WHERE pet_age > 1;	pets_1
SELECT PetID, weight  FROM Pets  WHERE pet_age > 1;	pets_1
SELECT PetType, AVG(pet_age) AS average_age, MAX(pet_age) AS maximum_age FROM Pets GROUP BY PetType;	pets_1
SELECT PetType, AVG(pet_age) AS average_age, MAX(pet_age) AS maximum_age FROM Pets GROUP BY PetType;	pets_1
SELECT PetType, AVG(weight) AS average_weight FROM Pets GROUP BY PetType;	pets_1
SELECT PetType, AVG(weight) AS average_weight FROM Pets GROUP BY PetType;	pets_1
SELECT Student.Fname, Student.Age FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID;	pets_1
SELECT DISTINCT Student.Fname, Student.Age FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID;	pets_1
SELECT Has_Pet.PetID FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID WHERE Student.LName = 'Smith';	pets_1
SELECT Has_Pet.PetID FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID WHERE Student.LName = 'Smith';	pets_1
SELECT Student.StuID, COUNT(Has_Pet.PetID) AS NumberOfPets FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID GROUP BY Student.StuID HAVING COUNT(Has_Pet.PetID) > 0;	pets_1
SELECT Has_Pet.StuID, COUNT(Has_Pet.PetID) AS PetCount FROM Has_Pet GROUP BY Has_Pet.StuID HAVING COUNT(Has_Pet.PetID) > 0;	pets_1
SELECT S.Fname, S.Sex FROM Student S JOIN Has_Pet HP ON S.StuID = HP.StuID GROUP BY S.StuID, S.Fname, S.Sex HAVING COUNT(HP.PetID) > 1;	pets_1
SELECT S.Fname, S.Sex FROM Student S JOIN Has_Pet HP ON S.StuID = HP.StuID GROUP BY S.StuID, S.Fname, S.Sex HAVING COUNT(HP.PetID) > 1;	pets_1
SELECT Student.LName FROM Student JOIN Has_Pet ON Student.StuID = Has_Pet.StuID JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE Pets.PetType = 'cat' AND Pets.pet_age = 3;	pets_1
SELECT Student.LName  FROM Student  JOIN Has_Pet ON Student.StuID = Has_Pet.StuID  JOIN Pets ON Has_Pet.PetID = Pets.PetID  WHERE Pets.PetType = 'cat' AND Pets.pet_age = 3;	pets_1
SELECT AVG(Age) AS AverageAge FROM Student WHERE StuID NOT IN (SELECT StuID FROM Has_Pet);	pets_1
SELECT AVG(Age) AS AverageAge FROM Student WHERE StuID NOT IN (SELECT StuID FROM Has_Pet);	pets_1
SELECT COUNT(*) AS NumberOfContinents FROM continents;	car_1
SELECT COUNT(*) AS NumberOfContinents FROM continents;	car_1
SELECT c.ContId, c.Continent, COUNT(co.CountryId) AS NumberOfCountries FROM continents c LEFT JOIN countries co ON c.ContId = co.Continent GROUP BY c.ContId, c.Continent;	car_1
SELECT c.ContId, c.Continent, COUNT(co.CountryId) AS CountryCount FROM continents c LEFT JOIN countries co ON c.ContId = co.Continent GROUP BY c.ContId, c.Continent;	car_1
SELECT COUNT(DISTINCT CountryName) AS NumberOfCountries FROM countries;	car_1
SELECT COUNT(DISTINCT CountryId) AS NumberOfCountries FROM countries;	car_1
SELECT cm.FullName, cm.Id, COUNT(ml.ModelId) AS NumberOfModels FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.FullName, cm.Id;	car_1
SELECT cm.Id, cm.FullName, COUNT(ml.ModelId) AS ModelCount FROM car_makers cm LEFT JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.FullName;	car_1
SELECT Model FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId ORDER BY CAST(Horsepower AS INTEGER) ASC LIMIT 1;	car_1
SELECT c.Model FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list ml ON cn.Model = ml.Model ORDER BY CAST(cd.Horsepower AS INTEGER) ASC LIMIT 1;	car_1
SELECT DISTINCT ml.Model FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list ml ON cn.Model = ml.Model WHERE cd.Weight < (SELECT AVG(Weight) FROM cars_data);	car_1
SELECT DISTINCT mn.Model FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list mn ON cn.Model = mn.Model WHERE cd.Weight < (SELECT AVG(Weight) FROM cars_data);	car_1
SELECT DISTINCT cm.Maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker JOIN car_names cn ON ml.Model = cn.Model JOIN cars_data cd ON cn.MakeId = cd.Id WHERE cd.Year = 1970;	car_1
SELECT DISTINCT cm.Maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker JOIN car_names cn ON ml.Model = cn.Model JOIN cars_data cd ON cn.MakeId = cd.Id WHERE cd.Year = 1970;	car_1
SELECT DISTINCT cm.Maker, cd.Year FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list ml ON cn.Model = ml.Model JOIN car_makers cm ON ml.Maker = cm.Id WHERE cd.Year = (SELECT MIN(Year) FROM cars_data);	car_1
SELECT cm.Maker, cd.Year FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list ml ON cn.Model = ml.Model JOIN car_makers cm ON ml.Maker = cm.Id ORDER BY cd.Year ASC LIMIT 1;	car_1
SELECT DISTINCT cars_data.Year, model_list.Model FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN model_list ON car_names.Model = model_list.Model WHERE cars_data.Year > 1980;	car_1
SELECT DISTINCT ml.Model FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN model_list ml ON cn.Model = ml.Model WHERE cd.Year > 1980;	car_1
SELECT c.Continent, COUNT(DISTINCT cm.Maker) AS MakerCount FROM continents c JOIN countries co ON c.ContId = co.Continent JOIN car_makers cm ON co.CountryId = cm.Country GROUP BY c.Continent;	car_1
SELECT c.Continent, COUNT(DISTINCT cm.Id) AS CarMakersCount FROM continents c LEFT JOIN countries co ON c.ContId = co.Continent LEFT JOIN car_makers cm ON co.CountryId = cm.Country GROUP BY c.Continent;	car_1
SELECT c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryName ORDER BY COUNT(cm.Id) DESC LIMIT 1;	car_1
SELECT c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryId, c.CountryName ORDER BY COUNT(cm.Id) DESC LIMIT 1;	car_1
SELECT COUNT(model_list.ModelId) AS ModelCount, car_makers.FullName FROM car_makers JOIN model_list ON car_makers.Id = model_list.Maker GROUP BY car_makers.FullName;	car_1
SELECT cm.Id, cm.FullName, COUNT(ml.ModelId) AS NumberOfModels FROM car_makers cm LEFT JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.FullName;	car_1
SELECT cars_data.Accelerate  FROM cars_data  JOIN car_names ON cars_data.Id = car_names.MakeId  JOIN model_list ON car_names.Model = model_list.Model  JOIN car_makers ON model_list.Maker = car_makers.Id  WHERE car_makers.Maker = 'amc' AND car_names.Make = 'hornet sportabout (sw)';	car_1
SELECT Accelerate  FROM cars_data  JOIN car_names ON cars_data.Id = car_names.MakeId  WHERE car_names.Model = 'Hornet Sportabout' AND car_names.Make = 'AMC';	car_1
SELECT COUNT(DISTINCT Maker) AS NumberOfCarMakers FROM car_makers WHERE Country IN (SELECT CountryId FROM countries WHERE CountryName = 'France');	car_1
SELECT COUNT(DISTINCT Maker) AS NumberOfMakers FROM car_makers WHERE Country IN (SELECT CountryId FROM countries WHERE CountryName = 'France');	car_1
SELECT COUNT(DISTINCT model_list.Model) AS NumberOfCarModels FROM car_makers JOIN countries ON car_makers.Country = countries.CountryId JOIN model_list ON car_makers.Id = model_list.Maker WHERE countries.CountryName = 'USA';	car_1
SELECT COUNT(DISTINCT ml.Model) AS CarModelCount FROM car_makers cm JOIN countries c ON cm.Country = c.CountryId JOIN model_list ml ON cm.Id = ml.Maker WHERE c.CountryName = 'United States';	car_1
SELECT AVG(CAST(MPG AS FLOAT)) AS Average_MPG FROM cars_data WHERE Cylinders = 4;	car_1
SELECT AVG(CAST(MPG AS FLOAT)) AS Average_MPG FROM cars_data WHERE Cylinders = 4;	car_1
SELECT MIN(Weight) AS SmallestWeight FROM cars_data WHERE Cylinders = 8 AND Year = 1974;	car_1
SELECT MIN(Weight) AS MinimumWeight FROM cars_data WHERE Cylinders = 8 AND Year = 1974;	car_1
SELECT DISTINCT cm.Maker, ml.Model FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker;	car_1
SELECT DISTINCT cm.Maker, ml.Model FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker;	car_1
SELECT DISTINCT c.CountryId, c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country;	car_1
SELECT DISTINCT c.CountryId, c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country;	car_1
SELECT COUNT(*) AS NumberOfCars FROM cars_data WHERE CAST(Horsepower AS INTEGER) > 150;	car_1
SELECT COUNT(*)  FROM cars_data  WHERE CAST(Horsepower AS INTEGER) > 150;	car_1
SELECT Year, AVG(Weight) AS AverageWeight FROM cars_data GROUP BY Year;	car_1
SELECT Year, AVG(Weight) AS Average_Weight FROM cars_data GROUP BY Year;	car_1
SELECT c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country WHERE c.Continent = (SELECT ContId FROM continents WHERE Continent = 'Europe') GROUP BY c.CountryName HAVING COUNT(cm.Id) >= 3;	car_1
SELECT c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country WHERE c.Continent = (SELECT ContId FROM continents WHERE Continent = 'Europe') GROUP BY c.CountryName HAVING COUNT(cm.Id) >= 3;	car_1
SELECT MAX(cars_data.Horsepower) AS MaxHorsepower, car_names.Make FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId WHERE cars_data.Cylinders = 3 GROUP BY car_names.Make;	car_1
SELECT MAX(Horsepower) AS MaxHorsepower, Make FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId WHERE Cylinders = 3 GROUP BY Make ORDER BY MaxHorsepower DESC LIMIT 1;	car_1
SELECT Model, MAX(CAST(MPG AS FLOAT)) AS Max_MPG FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId GROUP BY Model ORDER BY Max_MPG DESC LIMIT 1;	car_1
SELECT Model, MAX(MPG) AS Highest_MPG FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN model_list ON car_names.Model = model_list.Model GROUP BY Model ORDER BY Highest_MPG DESC LIMIT 1;	car_1
SELECT AVG(CAST(Horsepower AS FLOAT)) AS AverageHorsepower FROM cars_data WHERE Year < 1980;	car_1
SELECT AVG(CAST(Horsepower AS FLOAT)) AS AverageHorsepower FROM cars_data WHERE Year < 1980;	car_1
SELECT AVG(Edispl) AS AverageEdispl FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN model_list ON car_names.Model = model_list.Model JOIN car_makers ON model_list.Maker = car_makers.Id WHERE model_list.Model = 'volvo';	car_1
SELECT AVG(Edispl) AS average_edispl FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN model_list ON car_names.Model = model_list.Model JOIN car_makers ON model_list.Maker = car_makers.Id WHERE car_makers.Maker = 'Volvo';	car_1
SELECT Cylinders, MAX(Accelerate) AS MaxAccelerate FROM cars_data GROUP BY Cylinders;	car_1
SELECT Cylinders, MAX(Accelerate) AS MaxAccelerate FROM cars_data GROUP BY Cylinders;	car_1
SELECT ml.Maker, COUNT(DISTINCT ml.Model) AS VersionCount FROM model_list ml JOIN car_makers cm ON ml.Maker = cm.Id GROUP BY ml.Maker ORDER BY VersionCount DESC LIMIT 1;	car_1
SELECT ml.Model, COUNT(DISTINCT cd.Id) AS VersionCount FROM model_list ml JOIN car_names cn ON ml.Model = cn.Model JOIN cars_data cd ON cn.MakeId = cd.Id GROUP BY ml.Model ORDER BY VersionCount DESC LIMIT 1;	car_1
SELECT COUNT(*)  FROM cars_data  WHERE Cylinders > 4;	car_1
SELECT COUNT(*) AS NumberOfCars FROM cars_data WHERE Cylinders > 4;	car_1
SELECT COUNT(*) AS NumberOfCarsProduced FROM cars_data WHERE Year = 1980;	car_1
SELECT COUNT(*) AS NumberOfCarsMade FROM cars_data WHERE Year = 1980;	car_1
SELECT COUNT(*) AS NumberOfModels FROM model_list WHERE Maker = (SELECT Id FROM car_makers WHERE FullName = 'American Motor Company');	car_1
SELECT COUNT(*) AS NumberOfModels FROM model_list WHERE Maker = (SELECT Id FROM car_makers WHERE Maker = 'American Motor Company');	car_1
SELECT cm.FullName, cm.Id FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.FullName, cm.Id HAVING COUNT(ml.ModelId) > 3;	car_1
SELECT cm.Id, cm.Maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.Maker HAVING COUNT(ml.ModelId) > 3;	car_1
SELECT DISTINCT ml.Model FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker JOIN cars_data cd ON cd.Id = (SELECT MakeId FROM car_names WHERE Model = ml.Model) WHERE cm.FullName = 'General Motors' OR cd.Weight > 3500;	car_1
SELECT DISTINCT ml.Model FROM model_list ml JOIN car_makers cm ON ml.Maker = cm.Id JOIN cars_data cd ON cd.Id = (SELECT MakeId FROM car_names WHERE Model = ml.Model) WHERE cm.Maker = 'General Motors' OR cd.Weight > 3500;	car_1
SELECT DISTINCT Year FROM cars_data WHERE Weight >= 3000 AND Weight <= 4000;	car_1
SELECT DISTINCT Year FROM cars_data WHERE Weight < 4000    OR Weight > 3000 GROUP BY Year HAVING COUNT(CASE WHEN Weight < 4000 THEN 1 END) > 0    AND COUNT(CASE WHEN Weight > 3000 THEN 1 END) > 0;	car_1
SELECT Horsepower  FROM cars_data  WHERE Accelerate = (SELECT MAX(Accelerate) FROM cars_data);	car_1
SELECT Horsepower  FROM cars_data  ORDER BY Accelerate DESC  LIMIT 1;	car_1
SELECT Cylinders  FROM cars_data  JOIN car_names ON cars_data.Id = car_names.MakeId  JOIN model_list ON car_names.Model = model_list.Model  WHERE model_list.Model = 'volvo'  ORDER BY Accelerate ASC  LIMIT 1;	car_1
SELECT Cylinders  FROM cars_data  WHERE Id IN (     SELECT MakeId      FROM car_names      WHERE Model IN (         SELECT Model          FROM model_list          WHERE Maker IN (             SELECT Id              FROM car_makers              WHERE Maker = 'Volvo'         )     ) )  ORDER BY Accelerate ASC  LIMIT 1;	car_1
SELECT COUNT(*)  FROM cars_data  WHERE Accelerate > (SELECT MAX(Accelerate)                      FROM cars_data                      WHERE Horsepower = (SELECT MAX(Horsepower)                                          FROM cars_data));	car_1
SELECT COUNT(*)  FROM cars_data  WHERE Accelerate > (SELECT MAX(Accelerate)                      FROM cars_data                      WHERE Horsepower = (SELECT MAX(Horsepower) FROM cars_data));	car_1
SELECT COUNT(*) AS CountryCount FROM countries WHERE CountryId IN (     SELECT Country     FROM car_makers     GROUP BY Country     HAVING COUNT(*) > 2 );	car_1
SELECT COUNT(DISTINCT c.CountryId) AS NumberOfCountries FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryId HAVING COUNT(cm.Id) > 2;	car_1
SELECT COUNT(*)  FROM cars_data  WHERE Cylinders > 6;	car_1
SELECT COUNT(*) AS NumberOfCars FROM cars_data WHERE Cylinders > 6;	car_1
SELECT Model, MAX(Horsepower) AS MaxHorsepower FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId WHERE Cylinders = 4 GROUP BY Model ORDER BY MaxHorsepower DESC LIMIT 1;	car_1
SELECT Model, MAX(Horsepower) AS MaxHorsepower FROM cars_data WHERE Cylinders = 4 GROUP BY Model ORDER BY MaxHorsepower DESC LIMIT 1;	car_1
SELECT DISTINCT cm.Id AS makeid, cm.Maker AS make_name FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId JOIN car_makers cm ON cn.Make = cm.FullName WHERE cd.Horsepower > (SELECT MIN(Horsepower) FROM cars_data) AND cd.Cylinders <= 3;	car_1
SELECT cn.MakeId, cn.Make FROM cars_data cd JOIN car_names cn ON cd.Id = cn.MakeId WHERE cd.Cylinders < 4 AND cd.Horsepower < (SELECT MIN(Horsepower) FROM cars_data);	car_1
SELECT MAX(MPG)  FROM cars_data  WHERE Cylinders = 8 OR Year < 1980;	car_1
SELECT MAX(MPG)  FROM cars_data  WHERE Cylinders = 8 OR Year < 1980;	car_1
SELECT DISTINCT ml.Model FROM model_list ml JOIN car_makers cm ON ml.Maker = cm.Id JOIN cars_data cd ON cd.Id = (SELECT MakeId FROM car_names WHERE Model = ml.Model) WHERE cd.Weight < 3500 AND cm.FullName != 'Ford Motor Company';	car_1
SELECT DISTINCT ml.Model FROM model_list ml JOIN car_makers cm ON ml.Maker = cm.Id JOIN cars_data cd ON cd.Id = (SELECT MakeId FROM car_names WHERE Model = ml.Model) WHERE cd.Weight < 3500 AND cm.Maker != 'Ford Motor Company';	car_1
SELECT c.CountryName FROM countries c LEFT JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryId, c.CountryName HAVING COUNT(cm.Id) = 0;	car_1
SELECT CountryName  FROM countries  WHERE CountryId NOT IN (SELECT DISTINCT Country FROM car_makers);	car_1
SELECT cm.Id, cm.Maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.Maker HAVING COUNT(ml.ModelId) >= 2 AND COUNT(DISTINCT cm.Id) > 3;	car_1
SELECT cm.Id, cm.Maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker JOIN cars_data cd ON cd.Id = (SELECT MakeId FROM car_names WHERE Model = ml.Model) GROUP BY cm.Id, cm.Maker HAVING COUNT(DISTINCT ml.Model) >= 2 AND COUNT(cd.Id) > 3;	car_1
SELECT DISTINCT c.CountryId, c.CountryName FROM countries c LEFT JOIN car_makers cm ON c.CountryId = cm.Country LEFT JOIN model_list ml ON cm.Id = ml.Maker WHERE (SELECT COUNT(*) FROM car_makers WHERE Country = c.CountryId) > 3    OR ml.Model = 'fiat';	car_1
SELECT c.CountryId, c.CountryName FROM countries c LEFT JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryId, c.CountryName HAVING COUNT(cm.Id) > 3 OR c.CountryId IN (     SELECT DISTINCT cm.Country     FROM car_makers cm     JOIN model_list ml ON cm.Id = ml.Maker     WHERE ml.Model = 'fiat' );	car_1
SELECT Country  FROM airlines  WHERE Airline = 'JetBlue Airways';	flight_2
SELECT Country  FROM airlines  WHERE Airline = 'Jetblue Airways';	flight_2
SELECT Abbreviation  FROM airlines  WHERE Airline = 'JetBlue Airways';	flight_2
SELECT Abbreviation  FROM airlines  WHERE Airline = 'Jetblue Airways';	flight_2
SELECT Airline, Abbreviation  FROM airlines  WHERE Country = 'USA';	flight_2
SELECT Airline, Abbreviation  FROM airlines  WHERE Country = 'USA';	flight_2
SELECT AirportCode, AirportName  FROM airports  WHERE City = 'Anthony';	flight_2
SELECT AirportCode, AirportName  FROM airports  WHERE City = 'Anthony';	flight_2
SELECT COUNT(DISTINCT Airline) AS NumberOfAirlines FROM airlines;	flight_2
SELECT COUNT(*) AS total_airlines FROM airlines;	flight_2
SELECT COUNT(*) AS NumberOfAirports FROM airports;	flight_2
SELECT COUNT(*) AS NumberOfAirports FROM airports;	flight_2
SELECT COUNT(*) AS TotalFlights FROM flights;	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights;	flight_2
SELECT Airline FROM airlines WHERE Abbreviation = 'UAL';	flight_2
SELECT Airline  FROM airlines  WHERE Abbreviation = 'UAL';	flight_2
SELECT COUNT(*)  FROM airlines  WHERE Country = 'USA';	flight_2
SELECT COUNT(DISTINCT Airline) AS NumberOfAirlines FROM airlines WHERE Country = 'USA';	flight_2
SELECT City, Country  FROM airports  WHERE AirportName = 'Alton';	flight_2
SELECT City, Country  FROM airports  WHERE AirportName = 'Alton';	flight_2
SELECT AirportName  FROM airports  WHERE AirportCode = 'AKO';	flight_2
SELECT AirportName  FROM airports  WHERE AirportCode = 'AKO';	flight_2
SELECT AirportName  FROM airports  WHERE City = 'Aberdeen';	flight_2
SELECT AirportName  FROM airports  WHERE City = 'Aberdeen';	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights WHERE SourceAirport = 'APG';	flight_2
SELECT COUNT(*) AS FlightCount FROM flights WHERE SourceAirport = 'APG';	flight_2
SELECT COUNT(*)  FROM flights  WHERE DestAirport = 'ATO';	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights WHERE DestAirport = 'ATO';	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights WHERE SourceAirport IN (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights WHERE SourceAirport = 'ABZ';	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights JOIN airports ON flights.DestAirport = airports.AirportCode WHERE airports.City = 'Aberdeen';	flight_2
SELECT COUNT(*) AS NumberOfFlights FROM flights WHERE DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT COUNT(*)  FROM flights  WHERE SourceAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen')  AND DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Ashley');	flight_2
SELECT COUNT(*)  FROM flights  WHERE SourceAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen')  AND DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Ashley');	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Airline = 'JetBlue Airways';	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Airline = 'Jetblue Airways';	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Airline = 'United Airlines' AND flights.DestAirport = 'ASY';	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Abbreviation = 'UA' AND flights.DestAirport = 'ASY';	flight_2
SELECT COUNT(*)  FROM flights f  JOIN airlines a ON f.Airline = a.uid  WHERE a.Airline = 'United Airlines' AND f.SourceAirport = 'AHD';	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Abbreviation = 'UA' AND flights.SourceAirport = 'AHD';	flight_2
SELECT COUNT(*)  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  JOIN airports ON flights.DestAirport = airports.AirportCode  WHERE airlines.Airline = 'United Airlines' AND airports.City = 'Aberdeen';	flight_2
SELECT COUNT(*)  FROM flights f JOIN airlines a ON f.Airline = a.uid WHERE a.Airline = 'United Airlines' AND f.DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT a.City, COUNT(f.FlightNo) AS NumberOfArrivingFlights FROM airports a JOIN flights f ON a.AirportCode = f.DestAirport GROUP BY a.City ORDER BY NumberOfArrivingFlights DESC LIMIT 1;	flight_2
SELECT a.City, COUNT(f.DestAirport) AS Frequency FROM flights f JOIN airports a ON f.DestAirport = a.AirportCode GROUP BY a.City ORDER BY Frequency DESC LIMIT 1;	flight_2
SELECT a.City, COUNT(f.FlightNo) AS NumberOfDepartingFlights FROM airports a JOIN flights f ON a.AirportCode = f.SourceAirport GROUP BY a.City ORDER BY NumberOfDepartingFlights DESC LIMIT 1;	flight_2
SELECT a.City, COUNT(f.SourceAirport) AS Frequency FROM flights f JOIN airports a ON f.SourceAirport = a.AirportCode GROUP BY a.City ORDER BY Frequency DESC LIMIT 1;	flight_2
SELECT SourceAirport AS AirportCode FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) DESC LIMIT 1;	flight_2
SELECT SourceAirport AS AirportCode FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) DESC LIMIT 1;	flight_2
SELECT SourceAirport AS AirportCode FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) ASC LIMIT 1;	flight_2
SELECT SourceAirport AS AirportCode FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) ASC LIMIT 1;	flight_2
SELECT a.Airline, COUNT(f.FlightNo) AS NumberOfFlights FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline ORDER BY NumberOfFlights DESC LIMIT 1;	flight_2
SELECT a.Airline, COUNT(f.FlightNo) AS FlightCount FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline ORDER BY FlightCount DESC LIMIT 1;	flight_2
SELECT a.Abbreviation, a.Country FROM airlines a JOIN (     SELECT Airline, COUNT(*) AS flight_count     FROM flights     GROUP BY Airline     ORDER BY flight_count ASC     LIMIT 1 ) AS fewest_flights ON a.uid = fewest_flights.Airline;	flight_2
SELECT a.Abbreviation, a.Country FROM airlines a JOIN (     SELECT Airline, COUNT(*) AS FlightCount     FROM flights     GROUP BY Airline     ORDER BY FlightCount ASC     LIMIT 1 ) AS fewest_flights ON a.uid = fewest_flights.Airline;	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = 'AHD';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = 'AHD';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.DestAirport = 'AHD';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.DestAirport = 'AHD';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f1 ON a.uid = f1.Airline JOIN flights f2 ON a.uid = f2.Airline WHERE f1.SourceAirport = 'APG' AND f2.SourceAirport = 'CVO';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f1 ON a.uid = f1.Airline JOIN flights f2 ON a.uid = f2.Airline WHERE f1.SourceAirport = 'APG' AND f2.SourceAirport = 'CVO';	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = 'CVO' AND a.uid NOT IN (     SELECT f2.Airline     FROM flights f2     WHERE f2.SourceAirport = 'APG' );	flight_2
SELECT DISTINCT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = 'CVO' AND a.uid NOT IN (     SELECT DISTINCT f2.Airline     FROM flights f2     WHERE f2.SourceAirport = 'APG' );	flight_2
SELECT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING COUNT(f.FlightNo) >= 10;	flight_2
SELECT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING COUNT(f.FlightNo) >= 10;	flight_2
SELECT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING COUNT(f.FlightNo) < 200;	flight_2
SELECT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING COUNT(f.FlightNo) < 200;	flight_2
SELECT FlightNo  FROM flights  JOIN airlines ON flights.Airline = airlines.uid  WHERE airlines.Airline = 'United Airlines';	flight_2
SELECT FlightNo  FROM flights  WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'United Airlines');	flight_2
SELECT FlightNo  FROM flights  WHERE SourceAirport = 'APG';	flight_2
SELECT FlightNo  FROM flights  WHERE SourceAirport = 'APG';	flight_2
SELECT FlightNo  FROM flights  WHERE DestAirport = 'APG';	flight_2
SELECT FlightNo  FROM flights  WHERE DestAirport = 'APG';	flight_2
SELECT FlightNo  FROM flights  WHERE SourceAirport IN (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT FlightNo  FROM flights  WHERE SourceAirport = 'ABZ';	flight_2
SELECT FlightNo  FROM flights  WHERE DestAirport IN (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT FlightNo  FROM flights  WHERE DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen');	flight_2
SELECT COUNT(*)  FROM flights  JOIN airports ON flights.DestAirport = airports.AirportCode  WHERE airports.City IN ('Aberdeen', 'Abilene');	flight_2
SELECT COUNT(*)  FROM flights  WHERE DestAirport IN (     SELECT AirportCode      FROM airports      WHERE City IN ('Aberdeen', 'Abilene') );	flight_2
SELECT AirportName  FROM airports  WHERE AirportCode NOT IN (     SELECT SourceAirport FROM flights     UNION      SELECT DestAirport FROM flights );	flight_2
SELECT AirportCode, AirportName  FROM airports  WHERE AirportCode NOT IN (     SELECT SourceAirport FROM flights     UNION      SELECT DestAirport FROM flights );	flight_2
SELECT COUNT(*) AS Number_of_Employees FROM employee;	employee_hire_evaluation
SELECT COUNT(*) AS Number_of_Employees FROM employee;	employee_hire_evaluation
SELECT Name FROM employee ORDER BY Age ASC;	employee_hire_evaluation
SELECT Name  FROM employee  ORDER BY Age ASC;	employee_hire_evaluation
SELECT City, COUNT(*) AS Number_of_Employees FROM employee GROUP BY City;	employee_hire_evaluation
SELECT City, COUNT(Employee_ID) AS Employee_Count FROM employee GROUP BY City;	employee_hire_evaluation
SELECT City FROM employee WHERE Age < 30 GROUP BY City HAVING COUNT(Employee_ID) > 1;	employee_hire_evaluation
SELECT City FROM employee WHERE Age < 30 GROUP BY City HAVING COUNT(Employee_ID) > 1;	employee_hire_evaluation
SELECT Location, COUNT(*) AS Number_of_Shops FROM shop GROUP BY Location;	employee_hire_evaluation
SELECT Location, COUNT(*) AS Number_of_Shops FROM shop GROUP BY Location;	employee_hire_evaluation
SELECT Manager_name, District  FROM shop  WHERE Number_products = (SELECT MAX(Number_products) FROM shop);	employee_hire_evaluation
SELECT Manager_name, District  FROM shop  WHERE Number_products = (SELECT MAX(Number_products) FROM shop);	employee_hire_evaluation
SELECT MIN(Number_products) AS Min_Products, MAX(Number_products) AS Max_Products FROM shop;	employee_hire_evaluation
SELECT MIN(Number_products) AS Min_Products, MAX(Number_products) AS Max_Products FROM shop;	employee_hire_evaluation
SELECT Name, Location, District  FROM shop  ORDER BY Number_products DESC;	employee_hire_evaluation
SELECT Name, Location, District  FROM shop  ORDER BY Number_products DESC;	employee_hire_evaluation
SELECT Name  FROM shop  WHERE Number_products > (SELECT AVG(Number_products) FROM shop);	employee_hire_evaluation
SELECT Name  FROM shop  WHERE Number_products > (SELECT AVG(Number_products) FROM shop);	employee_hire_evaluation
SELECT e.Name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID GROUP BY e.Employee_ID, e.Name ORDER BY COUNT(ev.Year_awarded) DESC LIMIT 1;	employee_hire_evaluation
SELECT e.Name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID GROUP BY e.Employee_ID, e.Name ORDER BY COUNT(ev.Year_awarded) DESC LIMIT 1;	employee_hire_evaluation
SELECT e.Name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID ORDER BY ev.Bonus DESC LIMIT 1;	employee_hire_evaluation
SELECT e.Name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID ORDER BY ev.Bonus DESC LIMIT 1;	employee_hire_evaluation
SELECT e.Name FROM employee e LEFT JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID WHERE ev.Employee_ID IS NULL;	employee_hire_evaluation
SELECT e.Name FROM employee e LEFT JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID WHERE ev.Employee_ID IS NULL;	employee_hire_evaluation
SELECT s.Name FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name ORDER BY COUNT(h.Employee_ID) DESC LIMIT 1;	employee_hire_evaluation
SELECT s.Name FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name ORDER BY COUNT(h.Employee_ID) DESC LIMIT 1;	employee_hire_evaluation
SELECT Name  FROM shop  WHERE Shop_ID NOT IN (SELECT Shop_ID FROM hiring);	employee_hire_evaluation
SELECT s.Name FROM shop s LEFT JOIN hiring h ON s.Shop_ID = h.Shop_ID WHERE h.Employee_ID IS NULL;	employee_hire_evaluation
SELECT s.Name AS shop_name, COUNT(h.Employee_ID) AS number_of_employees_hired FROM shop s LEFT JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Name;	employee_hire_evaluation
SELECT s.Name AS Shop_Name, COUNT(h.Employee_ID) AS Number_of_Employees FROM shop s LEFT JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name;	employee_hire_evaluation
SELECT SUM(Bonus) AS total_bonus FROM evaluation;	employee_hire_evaluation
SELECT SUM(Bonus) AS Total_Bonus FROM evaluation;	employee_hire_evaluation
SELECT * FROM hiring JOIN employee ON hiring.Employee_ID = employee.Employee_ID JOIN shop ON hiring.Shop_ID = shop.Shop_ID;	employee_hire_evaluation
SELECT * FROM hiring JOIN employee ON hiring.Employee_ID = employee.Employee_ID JOIN shop ON hiring.Shop_ID = shop.Shop_ID;	employee_hire_evaluation
SELECT DISTINCT s1.District FROM shop s1 JOIN shop s2 ON s1.District = s2.District WHERE s1.Number_products < 3000 AND s2.Number_products > 10000;	employee_hire_evaluation
SELECT DISTINCT s1.District FROM shop s1 JOIN shop s2 ON s1.District = s2.District WHERE s1.Number_products < 3000 AND s2.Number_products > 10000;	employee_hire_evaluation
SELECT COUNT(DISTINCT Location) AS Different_Store_Locations FROM shop;	employee_hire_evaluation
SELECT COUNT(DISTINCT Location) AS distinct_store_locations FROM shop;	employee_hire_evaluation
SELECT COUNT(*) AS Total_Documents FROM Documents;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS NumberOfDocuments FROM Documents;	cre_Doc_Template_Mgt
SELECT Document_ID, Document_Name, Document_Description FROM Documents;	cre_Doc_Template_Mgt
SELECT Document_ID, Document_Name, Document_Description FROM Documents;	cre_Doc_Template_Mgt
SELECT Document_Name, Template_ID  FROM Documents  WHERE Document_Description LIKE '%w%';	cre_Doc_Template_Mgt
SELECT Document_Name, Template_ID  FROM Documents  WHERE Document_Description LIKE '%w%';	cre_Doc_Template_Mgt
SELECT d.Document_ID, d.Template_ID, d.Document_Description FROM Documents d WHERE d.Document_Name = 'Robbin CV';	cre_Doc_Template_Mgt
SELECT Document_ID, Template_ID, Document_Description  FROM Documents  WHERE Document_Name = 'Robbin CV';	cre_Doc_Template_Mgt
SELECT COUNT(DISTINCT Template_ID) AS Different_Templates_Count FROM Documents;	cre_Doc_Template_Mgt
SELECT COUNT(DISTINCT Template_Type_Code) AS Different_Template_Count FROM Templates;	cre_Doc_Template_Mgt
SELECT COUNT(DISTINCT d.Document_ID) AS Document_Count FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE t.Template_Type_Code = 'PPT';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Document_Count FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID JOIN Ref_Template_Types r ON t.Template_Type_Code = r.Template_Type_Code WHERE r.Template_Type_Description = 'PPT';	cre_Doc_Template_Mgt
SELECT Templates.Template_ID, COUNT(Documents.Document_ID) AS Number_of_Documents FROM Templates LEFT JOIN Documents ON Templates.Template_ID = Documents.Template_ID GROUP BY Templates.Template_ID;	cre_Doc_Template_Mgt
SELECT d.Template_ID, COUNT(d.Document_ID) AS Usage_Count FROM Documents d GROUP BY d.Template_ID;	cre_Doc_Template_Mgt
SELECT t.Template_ID, t.Template_Type_Code FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID GROUP BY t.Template_ID, t.Template_Type_Code ORDER BY COUNT(d.Document_ID) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT t.Template_ID, t.Template_Type_Code FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID GROUP BY t.Template_ID, t.Template_Type_Code ORDER BY COUNT(d.Document_ID) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT d.Template_ID FROM Documents d GROUP BY d.Template_ID HAVING COUNT(d.Document_ID) > 1;	cre_Doc_Template_Mgt
SELECT d.Template_ID FROM Documents d GROUP BY d.Template_ID HAVING COUNT(d.Document_ID) > 1;	cre_Doc_Template_Mgt
SELECT Template_ID  FROM Templates  WHERE Template_ID NOT IN (SELECT DISTINCT Template_ID FROM Documents);	cre_Doc_Template_Mgt
SELECT Template_ID  FROM Templates  WHERE Template_ID NOT IN (SELECT DISTINCT Template_ID FROM Documents);	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Total_Templates FROM Templates;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Template_Count FROM Templates;	cre_Doc_Template_Mgt
SELECT Template_ID, Version_Number, Template_Type_Code FROM Templates;	cre_Doc_Template_Mgt
SELECT Template_ID, Version_Number, Template_Type_Code FROM Templates;	cre_Doc_Template_Mgt
SELECT DISTINCT Template_Type_Code  FROM Templates;	cre_Doc_Template_Mgt
SELECT DISTINCT Template_Type_Code  FROM Ref_Template_Types;	cre_Doc_Template_Mgt
SELECT Template_ID  FROM Templates  WHERE Template_Type_Code IN ('PP', 'PPT');	cre_Doc_Template_Mgt
SELECT Template_ID  FROM Templates  WHERE Template_Type_Code IN ('PP', 'PPT');	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Template_Count FROM Templates WHERE Template_Type_Code = 'CV';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Template_Count FROM Templates WHERE Template_Type_Code = 'CV';	cre_Doc_Template_Mgt
SELECT Version_Number, Template_Type_Code  FROM Templates  WHERE Version_Number > 5;	cre_Doc_Template_Mgt
SELECT Version_Number, Template_Type_Code FROM Templates WHERE Version_Number > 5;	cre_Doc_Template_Mgt
SELECT      rtt.Template_Type_Code,      COUNT(t.Template_ID) AS Number_of_Templates FROM      Ref_Template_Types rtt LEFT JOIN      Templates t ON rtt.Template_Type_Code = t.Template_Type_Code GROUP BY      rtt.Template_Type_Code;	cre_Doc_Template_Mgt
SELECT      rtt.Template_Type_Code,      COUNT(t.Template_ID) AS Template_Count FROM      Ref_Template_Types rtt LEFT JOIN      Templates t ON rtt.Template_Type_Code = t.Template_Type_Code GROUP BY      rtt.Template_Type_Code;	cre_Doc_Template_Mgt
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT RTT.Template_Type_Code FROM Ref_Template_Types RTT LEFT JOIN Templates T ON RTT.Template_Type_Code = T.Template_Type_Code GROUP BY RTT.Template_Type_Code HAVING COUNT(T.Template_ID) < 3;	cre_Doc_Template_Mgt
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code HAVING COUNT(Template_ID) < 3;	cre_Doc_Template_Mgt
SELECT MIN(Version_Number) AS Smallest_Version_Number, Template_Type_Code FROM Templates GROUP BY Template_Type_Code;	cre_Doc_Template_Mgt
SELECT MIN(Version_Number) AS Lowest_Version_Number, Template_Type_Code FROM Templates GROUP BY Template_Type_Code;	cre_Doc_Template_Mgt
SELECT T.Template_Type_Code FROM Documents D JOIN Templates T ON D.Template_ID = T.Template_ID WHERE D.Document_Name = 'Data base';	cre_Doc_Template_Mgt
SELECT t.Template_Type_Code FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE d.Document_Name = 'Data base';	cre_Doc_Template_Mgt
SELECT d.Document_Name FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE t.Template_Type_Code = 'BK';	cre_Doc_Template_Mgt
SELECT d.Document_Name FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE t.Template_Type_Code = 'BK';	cre_Doc_Template_Mgt
SELECT      rtt.Template_Type_Code,      COUNT(d.Document_ID) AS Document_Count FROM      Ref_Template_Types rtt LEFT JOIN      Templates t ON rtt.Template_Type_Code = t.Template_Type_Code LEFT JOIN      Documents d ON t.Template_ID = d.Template_ID GROUP BY      rtt.Template_Type_Code;	cre_Doc_Template_Mgt
SELECT      rtt.Template_Type_Code,      COUNT(d.Document_ID) AS Document_Count FROM      Ref_Template_Types rtt LEFT JOIN      Templates t ON rtt.Template_Type_Code = t.Template_Type_Code LEFT JOIN      Documents d ON t.Template_ID = d.Template_ID GROUP BY      rtt.Template_Type_Code;	cre_Doc_Template_Mgt
SELECT tt.Template_Type_Code FROM Ref_Template_Types tt JOIN Templates t ON tt.Template_Type_Code = t.Template_Type_Code JOIN Documents d ON t.Template_ID = d.Template_ID GROUP BY tt.Template_Type_Code ORDER BY COUNT(d.Document_ID) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT Template_Type_Code FROM Templates JOIN Documents ON Templates.Template_ID = Documents.Template_ID GROUP BY Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT RTT.Template_Type_Code FROM Ref_Template_Types RTT LEFT JOIN Templates T ON RTT.Template_Type_Code = T.Template_Type_Code LEFT JOIN Documents D ON T.Template_ID = D.Template_ID WHERE D.Document_ID IS NULL;	cre_Doc_Template_Mgt
SELECT RTT.Template_Type_Code FROM Ref_Template_Types RTT LEFT JOIN Templates T ON RTT.Template_Type_Code = T.Template_Type_Code LEFT JOIN Documents D ON T.Template_ID = D.Template_ID WHERE D.Document_ID IS NULL;	cre_Doc_Template_Mgt
SELECT Template_Type_Code, Template_Type_Description FROM Ref_Template_Types;	cre_Doc_Template_Mgt
SELECT Template_Type_Code, Template_Type_Description  FROM Ref_Template_Types;	cre_Doc_Template_Mgt
SELECT Template_Type_Description  FROM Ref_Template_Types  WHERE Template_Type_Code = 'AD';	cre_Doc_Template_Mgt
SELECT Template_Type_Description  FROM Ref_Template_Types  WHERE Template_Type_Code = 'AD';	cre_Doc_Template_Mgt
SELECT Template_Type_Code  FROM Ref_Template_Types  WHERE Template_Type_Description = 'Book';	cre_Doc_Template_Mgt
SELECT Template_Type_Code  FROM Ref_Template_Types  WHERE Template_Type_Description = 'Book';	cre_Doc_Template_Mgt
SELECT DISTINCT rtt.Template_Type_Description FROM Ref_Template_Types rtt JOIN Templates t ON rtt.Template_Type_Code = t.Template_Type_Code JOIN Documents d ON t.Template_ID = d.Template_ID;	cre_Doc_Template_Mgt
SELECT DISTINCT t.Template_Details FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID;	cre_Doc_Template_Mgt
SELECT t.Template_ID FROM Templates t JOIN Ref_Template_Types r ON t.Template_Type_Code = r.Template_Type_Code WHERE r.Template_Type_Description = 'Presentation';	cre_Doc_Template_Mgt
SELECT Template_ID  FROM Templates  WHERE Template_ID IN (     SELECT Template_ID      FROM Ref_Template_Types      WHERE Template_Type_Description = 'Presentation' );	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Total_Paragraphs FROM Paragraphs;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS NumberOfParagraphs FROM Paragraphs;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS Paragraph_Count FROM Paragraphs p JOIN Documents d ON p.Document_ID = d.Document_ID WHERE d.Document_Name = 'Summer Show';	cre_Doc_Template_Mgt
SELECT COUNT(*) AS NumberOfParagraphs FROM Paragraphs WHERE Document_ID = (SELECT Document_ID FROM Documents WHERE Document_Name = 'Summer Show');	cre_Doc_Template_Mgt
SELECT *  FROM Paragraphs  WHERE Paragraph_Text = 'Korea ';	cre_Doc_Template_Mgt
SELECT *  FROM Paragraphs  WHERE Paragraph_Text LIKE '%Korea%';	cre_Doc_Template_Mgt
SELECT p.Paragraph_ID, p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON p.Document_ID = d.Document_ID WHERE d.Document_Name = 'Welcome to NY';	cre_Doc_Template_Mgt
SELECT p.Paragraph_ID, p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON p.Document_ID = d.Document_ID WHERE d.Document_Name = 'Welcome to NY';	cre_Doc_Template_Mgt
SELECT Paragraph_Text  FROM Paragraphs  JOIN Documents ON Paragraphs.Document_ID = Documents.Document_ID  WHERE Documents.Document_Name = 'Customer reviews';	cre_Doc_Template_Mgt
SELECT Paragraph_Text  FROM Paragraphs  WHERE Document_ID = (SELECT Document_ID                       FROM Documents                       WHERE Document_Name = 'Customer reviews');	cre_Doc_Template_Mgt
SELECT d.Document_ID, COUNT(p.Paragraph_ID) AS Number_of_Paragraphs FROM Documents d LEFT JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID ORDER BY d.Document_ID;	cre_Doc_Template_Mgt
SELECT d.Document_ID, COUNT(p.Paragraph_ID) AS Number_of_Paragraphs FROM Documents d LEFT JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID ORDER BY d.Document_ID;	cre_Doc_Template_Mgt
SELECT      d.Document_ID,      d.Document_Name,      COUNT(p.Paragraph_ID) AS Number_of_Paragraphs FROM      Documents d LEFT JOIN      Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY      d.Document_ID, d.Document_Name;	cre_Doc_Template_Mgt
SELECT d.Document_ID, d.Document_Name, COUNT(p.Paragraph_ID) AS Number_of_Paragraphs FROM Documents d LEFT JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name;	cre_Doc_Template_Mgt
SELECT p.Document_ID FROM Paragraphs p GROUP BY p.Document_ID HAVING COUNT(p.Paragraph_ID) >= 2;	cre_Doc_Template_Mgt
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID HAVING COUNT(Paragraph_ID) >= 2;	cre_Doc_Template_Mgt
SELECT d.Document_ID, d.Document_Name FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name ORDER BY COUNT(p.Paragraph_ID) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT d.Document_ID, d.Document_Name FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name ORDER BY COUNT(p.Paragraph_ID) DESC LIMIT 1;	cre_Doc_Template_Mgt
SELECT Document_ID FROM Documents WHERE Document_ID IN (     SELECT Document_ID     FROM Paragraphs     GROUP BY Document_ID     ORDER BY COUNT(Paragraph_ID) ASC     LIMIT 1 );	cre_Doc_Template_Mgt
SELECT Document_ID FROM Documents WHERE Document_ID = (     SELECT Document_ID     FROM Paragraphs     GROUP BY Document_ID     ORDER BY COUNT(Paragraph_ID) ASC     LIMIT 1 );	cre_Doc_Template_Mgt
SELECT d.Document_ID FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID HAVING COUNT(p.Paragraph_ID) BETWEEN 1 AND 2;	cre_Doc_Template_Mgt
SELECT Document_ID FROM Documents WHERE Document_ID IN (     SELECT Document_ID     FROM Paragraphs     GROUP BY Document_ID     HAVING COUNT(Paragraph_ID) BETWEEN 1 AND 2 );	cre_Doc_Template_Mgt
SELECT DISTINCT d.Document_ID FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID WHERE p.Paragraph_Text IN ('Brazil', 'Ireland');	cre_Doc_Template_Mgt
SELECT DISTINCT d.Document_ID FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID WHERE p.Paragraph_Text IN ('Brazil', 'Ireland') GROUP BY d.Document_ID HAVING COUNT(DISTINCT p.Paragraph_Text) = 2;	cre_Doc_Template_Mgt
SELECT COUNT(*) AS NumberOfTeachers FROM teacher;	course_teach
SELECT COUNT(*) AS total_teachers FROM teacher;	course_teach
SELECT Name FROM teacher ORDER BY Age ASC;	course_teach
SELECT Name  FROM teacher  ORDER BY Age ASC;	course_teach
SELECT Age, Hometown FROM teacher;	course_teach
SELECT Age, Hometown FROM teacher;	course_teach
SELECT Name  FROM teacher  WHERE Hometown <> 'Little Lever Urban District';	course_teach
SELECT Name  FROM teacher  WHERE Hometown <> 'Little Lever Urban District';	course_teach
SELECT Name  FROM teacher  WHERE Age IN ('32', '33');	course_teach
SELECT Name  FROM teacher  WHERE Age IN ('32', '33');	course_teach
SELECT Hometown  FROM teacher  WHERE Age = (SELECT MIN(Age) FROM teacher);	course_teach
SELECT Hometown  FROM teacher  ORDER BY Age ASC  LIMIT 1;	course_teach
SELECT Hometown, COUNT(*) AS Number_of_Teachers FROM teacher GROUP BY Hometown;	course_teach
SELECT Hometown, COUNT(*) AS Teacher_Count FROM teacher GROUP BY Hometown;	course_teach
SELECT Hometown FROM teacher GROUP BY Hometown ORDER BY COUNT(*) DESC LIMIT 1;	course_teach
SELECT Hometown, COUNT(*) AS Hometown_Count FROM teacher GROUP BY Hometown ORDER BY Hometown_Count DESC LIMIT 1;	course_teach
SELECT Hometown FROM teacher GROUP BY Hometown HAVING COUNT(Teacher_ID) >= 2;	course_teach
SELECT Hometown FROM teacher GROUP BY Hometown HAVING COUNT(Teacher_ID) >= 2;	course_teach
SELECT teacher.Name, course.Course FROM teacher JOIN course_arrange ON teacher.Teacher_ID = course_arrange.Teacher_ID JOIN course ON course_arrange.Course_ID = course.Course_ID;	course_teach
SELECT teacher.Name, course.Course FROM teacher JOIN course_arrange ON teacher.Teacher_ID = course_arrange.Teacher_ID JOIN course ON course_arrange.Course_ID = course.Course_ID;	course_teach
SELECT teacher.Name, course.Course FROM teacher JOIN course_arrange ON teacher.Teacher_ID = course_arrange.Teacher_ID JOIN course ON course_arrange.Course_ID = course.Course_ID ORDER BY teacher.Name ASC;	course_teach
SELECT teacher.Name, course.Course FROM teacher JOIN course_arrange ON teacher.Teacher_ID = course_arrange.Teacher_ID JOIN course ON course_arrange.Course_ID = course.Course_ID ORDER BY teacher.Name ASC;	course_teach
SELECT t.Name  FROM teacher t JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID JOIN course c ON ca.Course_ID = c.Course_ID WHERE c.Course = 'math';	course_teach
SELECT DISTINCT teacher.Name FROM teacher JOIN course_arrange ON teacher.Teacher_ID = course_arrange.Teacher_ID JOIN course ON course_arrange.Course_ID = course.Course_ID WHERE course.Course LIKE '%math%';	course_teach
SELECT t.Name, COUNT(ca.Course_ID) AS Number_of_Courses FROM teacher t LEFT JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Name;	course_teach
SELECT t.Name, COUNT(ca.Course_ID) AS Number_of_Courses FROM teacher t LEFT JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Name;	course_teach
SELECT t.Name FROM teacher t JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Teacher_ID, t.Name HAVING COUNT(ca.Course_ID) >= 2;	course_teach
SELECT t.Name FROM teacher t JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Teacher_ID, t.Name HAVING COUNT(ca.Course_ID) >= 2;	course_teach
SELECT Name  FROM teacher  WHERE Teacher_ID NOT IN (SELECT Teacher_ID FROM course_arrange);	course_teach
SELECT DISTINCT t.Name FROM teacher t WHERE t.Teacher_ID NOT IN (     SELECT ca.Teacher_ID     FROM course_arrange ca );	course_teach
SELECT COUNT(*) AS Number_of_Visitors_Below_30 FROM visitor WHERE Age < 30;	museum_visit
SELECT Name  FROM visitor  WHERE Level_of_membership > 4  ORDER BY Level_of_membership DESC;	museum_visit
SELECT AVG(Age) AS average_age FROM visitor WHERE Level_of_membership <= 4;	museum_visit
SELECT Name, Level_of_membership  FROM visitor  WHERE Level_of_membership > 4  ORDER BY Age DESC;	museum_visit
SELECT Museum_ID, Name  FROM museum  WHERE Num_of_Staff = (SELECT MAX(Num_of_Staff) FROM museum);	museum_visit
SELECT AVG(Num_of_Staff) AS Average_Staff FROM museum WHERE Open_Year < '2009';	museum_visit
SELECT Open_Year, Num_of_Staff  FROM museum  WHERE Name = 'Plaza Museum';	museum_visit
SELECT Name  FROM museum  WHERE Num_of_Staff > (SELECT MIN(Num_of_Staff)                         FROM museum                         WHERE Open_Year > '2010');	museum_visit
SELECT v.ID, v.Name, v.Age FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID GROUP BY v.ID, v.Name, v.Age HAVING COUNT(vi.Museum_ID) > 1;	museum_visit
SELECT v.ID, v.Name, v.Level_of_membership FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID GROUP BY v.ID, v.Name, v.Level_of_membership ORDER BY SUM(vi.Total_spent) DESC LIMIT 1;	museum_visit
SELECT m.Museum_ID, m.Name FROM museum m JOIN visit v ON m.Museum_ID = v.Museum_ID GROUP BY m.Museum_ID, m.Name ORDER BY COUNT(v.visitor_ID) DESC LIMIT 1;	museum_visit
SELECT Name  FROM museum  WHERE Museum_ID NOT IN (SELECT Museum_ID FROM visit);	museum_visit
SELECT v.Name, v.Age FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID ORDER BY vi.Num_of_Ticket DESC LIMIT 1;	museum_visit
SELECT AVG(Num_of_Ticket) AS Average_Tickets, MAX(Num_of_Ticket) AS Maximum_Tickets FROM visit;	museum_visit
SELECT SUM(v.Total_spent) AS total_ticket_expense FROM visitor AS vi JOIN visit AS v ON vi.ID = v.visitor_ID WHERE vi.Level_of_membership = 1;	museum_visit
SELECT v.Name FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID JOIN museum m ON vi.Museum_ID = m.Museum_ID WHERE m.Open_Year < '2009' AND v.ID IN (     SELECT vi2.visitor_ID     FROM visit vi2     JOIN museum m2 ON vi2.Museum_ID = m2.Museum_ID     WHERE m2.Open_Year > '2011' ) GROUP BY v.Name HAVING COUNT(DISTINCT m.Museum_ID) = 2;	museum_visit
SELECT COUNT(DISTINCT v.ID) AS Number_of_Visitors FROM visitor v WHERE v.ID NOT IN (     SELECT DISTINCT vi.visitor_ID     FROM visit vi     JOIN museum m ON vi.Museum_ID = m.Museum_ID     WHERE m.Open_Year > '2010' );	museum_visit
SELECT COUNT(*)  FROM museum  WHERE Open_Year < '2008' OR Open_Year > '2013';	museum_visit
SELECT COUNT(*) AS total_players FROM players;	wta_1
SELECT COUNT(*) AS player_count FROM players;	wta_1
SELECT COUNT(*) AS total_matches FROM matches;	wta_1
SELECT COUNT(*) AS number_of_matches FROM matches;	wta_1
SELECT first_name, birth_date  FROM players  WHERE country_code = 'USA';	wta_1
SELECT first_name, birth_date  FROM players  WHERE country_code = 'USA';	wta_1
SELECT      AVG(winner_age) AS average_winner_age,      AVG(loser_age) AS average_loser_age  FROM      matches;	wta_1
SELECT      AVG(winner_age) AS average_winner_age,      AVG(loser_age) AS average_loser_age  FROM      matches;	wta_1
SELECT AVG(winner_rank) AS average_winner_rank FROM matches;	wta_1
SELECT AVG(winner_rank) AS average_rank FROM matches;	wta_1
SELECT MAX(loser_rank) AS highest_rank_of_losers FROM matches;	wta_1
SELECT MIN(loser_rank) AS best_rank_of_losers FROM matches;	wta_1
SELECT COUNT(DISTINCT country_code) AS distinct_country_codes FROM players;	wta_1
SELECT COUNT(DISTINCT country_code) AS distinct_countries FROM players;	wta_1
SELECT COUNT(DISTINCT loser_name) AS distinct_loser_names FROM matches;	wta_1
SELECT COUNT(DISTINCT loser_name) AS different_loser_names FROM matches;	wta_1
SELECT tourney_name  FROM matches  GROUP BY tourney_name  HAVING COUNT(*) > 10;	wta_1
SELECT tourney_name  FROM matches  GROUP BY tourney_name  HAVING COUNT(*) > 10;	wta_1
SELECT DISTINCT p.first_name, p.last_name FROM players p JOIN matches m1 ON p.player_id = m1.winner_id AND m1.year = 2013 JOIN matches m2 ON p.player_id = m2.winner_id AND m2.year = 2016;	wta_1
SELECT DISTINCT p.first_name, p.last_name FROM players p JOIN matches m1 ON p.player_id = m1.winner_id AND m1.year = 2013 JOIN matches m2 ON p.player_id = m2.winner_id AND m2.year = 2016;	wta_1
SELECT COUNT(*) AS total_matches FROM matches WHERE year IN (2013, 2016);	wta_1
SELECT COUNT(*) AS matches_played FROM matches WHERE year IN (2013, 2016);	wta_1
SELECT DISTINCT p.country_code, p.first_name FROM players p JOIN matches m1 ON p.player_id = m1.winner_id JOIN matches m2 ON p.player_id = m2.winner_id WHERE m1.tourney_name = 'WTA Championships' AND m2.tourney_name = 'Australian Open';	wta_1
SELECT DISTINCT p.first_name, p.country_code FROM players p JOIN matches m1 ON p.player_id = m1.winner_id JOIN matches m2 ON p.player_id = m2.winner_id WHERE m1.tourney_name = 'WTA Championships' AND m2.tourney_name = 'Australian Open';	wta_1
SELECT first_name, country_code  FROM players  ORDER BY birth_date  LIMIT 1;	wta_1
SELECT first_name, country_code  FROM players  ORDER BY birth_date  LIMIT 1;	wta_1
SELECT first_name, last_name  FROM players  ORDER BY birth_date;	wta_1
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM players ORDER BY birth_date;	wta_1
SELECT first_name, last_name  FROM players  WHERE hand IN ('left', 'L')  ORDER BY birth_date;	wta_1
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM players WHERE hand = 'left' ORDER BY birth_date;	wta_1
SELECT p.first_name, p.country_code FROM players p JOIN rankings r ON p.player_id = r.player_id ORDER BY r.tours DESC LIMIT 1;	wta_1
SELECT p.first_name, p.country_code FROM players p JOIN rankings r ON p.player_id = r.player_id ORDER BY r.tours DESC LIMIT 1;	wta_1
SELECT year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY match_count DESC LIMIT 1;	wta_1
SELECT year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY match_count DESC LIMIT 1;	wta_1
SELECT winner_name, winner_rank_points FROM matches GROUP BY winner_id, winner_name, winner_rank_points ORDER BY COUNT(winner_id) DESC LIMIT 1;	wta_1
SELECT winner_name, winner_rank_points FROM matches GROUP BY winner_name, winner_rank_points ORDER BY COUNT(*) DESC LIMIT 1;	wta_1
SELECT winner_name  FROM matches  WHERE tourney_name = 'Australian Open'  ORDER BY winner_rank_points DESC  LIMIT 1;	wta_1
SELECT winner_name FROM matches WHERE tourney_name = 'Australian Open' ORDER BY winner_rank_points DESC LIMIT 1;	wta_1
SELECT winner_name, loser_name  FROM matches  WHERE minutes = (SELECT MAX(minutes) FROM matches);	wta_1
SELECT winner_name, loser_name  FROM matches  WHERE minutes = (SELECT MAX(minutes) FROM matches);	wta_1
SELECT p.first_name, AVG(r.ranking) AS average_ranking FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.first_name;	wta_1
SELECT p.first_name, AVG(r.ranking) AS average_ranking FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.first_name;	wta_1
SELECT p.first_name, SUM(r.ranking_points) AS total_ranking_points FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.first_name;	wta_1
SELECT p.first_name, SUM(r.ranking_points) AS total_ranking_points FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.first_name;	wta_1
SELECT country_code, COUNT(player_id) AS number_of_players FROM players GROUP BY country_code;	wta_1
SELECT country_code, COUNT(*) AS player_count FROM players GROUP BY country_code;	wta_1
SELECT country_code FROM players GROUP BY country_code ORDER BY COUNT(player_id) DESC LIMIT 1;	wta_1
SELECT country_code FROM players GROUP BY country_code ORDER BY COUNT(player_id) DESC LIMIT 1;	wta_1
SELECT country_code FROM players GROUP BY country_code HAVING COUNT(player_id) > 50;	wta_1
SELECT country_code FROM players GROUP BY country_code HAVING COUNT(player_id) > 50;	wta_1
SELECT ranking_date, SUM(tours) AS total_tours FROM rankings GROUP BY ranking_date;	wta_1
SELECT ranking_date, SUM(tours) AS total_tours FROM rankings GROUP BY ranking_date;	wta_1
SELECT year, COUNT(*) AS number_of_matches FROM matches GROUP BY year ORDER BY year;	wta_1
SELECT year, COUNT(*) AS matches_played FROM matches GROUP BY year ORDER BY year;	wta_1
SELECT winner_name, winner_rank FROM matches ORDER BY winner_age ASC LIMIT 3;	wta_1
SELECT p.first_name, p.last_name, m.winner_age FROM matches m JOIN players p ON m.winner_id = p.player_id ORDER BY p.birth_date DESC LIMIT 3;	wta_1
SELECT COUNT(DISTINCT winner_id) AS different_left_handed_winners FROM matches JOIN players ON matches.winner_id = players.player_id WHERE players.hand = 'left' AND matches.tourney_name = 'WTA Championships';	wta_1
SELECT COUNT(DISTINCT matches.winner_id) AS left_handed_winners FROM matches JOIN players ON matches.winner_id = players.player_id WHERE players.hand = 'left' AND matches.tourney_name = 'WTA Championships';	wta_1
SELECT p.first_name, p.country_code, p.birth_date FROM players p JOIN matches m ON p.player_id = m.winner_id ORDER BY m.winner_rank_points DESC LIMIT 1;	wta_1
SELECT p.first_name, p.country_code, p.birth_date FROM players p JOIN matches m ON p.player_id = m.winner_id ORDER BY m.winner_rank_points DESC LIMIT 1;	wta_1
SELECT hand, COUNT(player_id) AS player_count FROM players GROUP BY hand;	wta_1
SELECT hand, COUNT(*) AS player_count FROM players GROUP BY hand;	wta_1
SELECT COUNT(*) AS captured_ships FROM ship WHERE disposition_of_ship = 'Captured';	battle_death
SELECT name, tonnage  FROM ship  ORDER BY name DESC;	battle_death
SELECT name, date, result FROM battle;	battle_death
SELECT      MAX(d.killed) AS max_death_toll,      MIN(d.killed) AS min_death_toll  FROM      death d  JOIN      ship s ON d.caused_by_ship_id = s.id  JOIN      battle b ON s.lost_in_battle = b.id  GROUP BY      b.id;	battle_death
SELECT AVG(injured) AS average_injuries FROM death;	battle_death
SELECT d.killed, d.injured FROM death d JOIN ship s ON d.caused_by_ship_id = s.id WHERE s.tonnage = 't';	battle_death
SELECT name, result  FROM battle  WHERE bulgarian_commander <> 'Boril';	battle_death
SELECT DISTINCT b.id, b.name FROM battle b JOIN ship s ON b.id = s.lost_in_battle WHERE s.ship_type = 'Brig';	battle_death
SELECT b.id, b.name FROM battle b JOIN ship s ON b.id = s.lost_in_battle JOIN death d ON s.id = d.caused_by_ship_id GROUP BY b.id, b.name HAVING SUM(d.killed) > 10;	battle_death
SELECT s.id, s.name FROM ship s JOIN death d ON s.id = d.caused_by_ship_id GROUP BY s.id, s.name ORDER BY SUM(d.injured) DESC LIMIT 1;	battle_death
SELECT DISTINCT name  FROM battle  WHERE bulgarian_commander = 'Kaloyan' AND latin_commander = 'Baldwin I';	battle_death
SELECT COUNT(DISTINCT result) AS different_results FROM battle;	battle_death
SELECT COUNT(DISTINCT b.id) AS battles_without_lost_ship FROM battle b LEFT JOIN ship s ON b.id = s.lost_in_battle WHERE s.tonnage != '225' OR s.lost_in_battle IS NULL;	battle_death
SELECT b.name, b.date FROM battle b JOIN ship s1 ON b.id = s1.lost_in_battle JOIN ship s2 ON b.id = s2.lost_in_battle WHERE s1.name = 'Lettice' AND s2.name = 'HMS Atalanta';	battle_death
SELECT b.name, b.result, b.bulgarian_commander FROM battle b LEFT JOIN ship s ON b.id = s.lost_in_battle WHERE s.id IS NULL AND b.id IN (     SELECT id     FROM ship     WHERE location = 'English Channel' );	battle_death
SELECT note  FROM death  WHERE note LIKE '%East%';	battle_death
SELECT line_1, line_2 FROM Addresses;	student_transcripts_tracking
SELECT line_1, line_2 FROM Addresses;	student_transcripts_tracking
SELECT COUNT(*) AS total_courses FROM Courses;	student_transcripts_tracking
SELECT COUNT(*) AS total_courses FROM Courses;	student_transcripts_tracking
SELECT course_description  FROM Courses  WHERE course_name = 'Math';	student_transcripts_tracking
SELECT course_description  FROM Courses  WHERE course_name LIKE '%math%';	student_transcripts_tracking
SELECT zip_postcode  FROM Addresses  WHERE city = 'Port Chelsea';	student_transcripts_tracking
SELECT zip_postcode  FROM Addresses  WHERE city = 'Port Chelsea';	student_transcripts_tracking
SELECT d.department_name, d.department_id FROM Departments d JOIN Degree_Programs dp ON d.department_id = dp.department_id GROUP BY d.department_id, d.department_name ORDER BY COUNT(dp.degree_program_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT d.department_name, d.department_id FROM Departments d JOIN Degree_Programs dp ON d.department_id = dp.department_id GROUP BY d.department_id, d.department_name ORDER BY COUNT(dp.degree_program_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT COUNT(DISTINCT department_id) AS number_of_departments FROM Degree_Programs;	student_transcripts_tracking
SELECT COUNT(DISTINCT department_id) AS different_departments FROM Degree_Programs;	student_transcripts_tracking
SELECT COUNT(DISTINCT degree_summary_name) AS different_degree_names FROM Degree_Programs;	student_transcripts_tracking
SELECT COUNT(DISTINCT degree_summary_name) AS different_degrees FROM Degree_Programs;	student_transcripts_tracking
SELECT COUNT(*) AS degree_count FROM Degree_Programs JOIN Departments ON Degree_Programs.department_id = Departments.department_id WHERE Departments.department_name = 'Engineering';	student_transcripts_tracking
SELECT COUNT(*) AS degree_count FROM Degree_Programs dp JOIN Departments d ON dp.department_id = d.department_id WHERE d.department_name = 'Engineering';	student_transcripts_tracking
SELECT section_name, section_description  FROM Sections;	student_transcripts_tracking
SELECT section_name, section_description  FROM Sections;	student_transcripts_tracking
SELECT c.course_id, c.course_name FROM Courses c JOIN Sections s ON c.course_id = s.course_id GROUP BY c.course_id, c.course_name HAVING COUNT(s.section_id) <= 2;	student_transcripts_tracking
SELECT c.course_id, c.course_name FROM Courses c LEFT JOIN Sections s ON c.course_id = s.course_id GROUP BY c.course_id, c.course_name HAVING COUNT(s.section_id) < 2;	student_transcripts_tracking
SELECT section_name  FROM Sections  ORDER BY section_name DESC;	student_transcripts_tracking
SELECT section_name  FROM Sections  ORDER BY section_name DESC;	student_transcripts_tracking
SELECT s.semester_id, s.semester_name FROM Student_Enrolment se JOIN Semesters s ON se.semester_id = s.semester_id GROUP BY s.semester_id, s.semester_name ORDER BY COUNT(se.student_enrolment_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT s.semester_name, se.semester_id FROM Semesters s JOIN Student_Enrolment se ON s.semester_id = se.semester_id GROUP BY s.semester_id, s.semester_name HAVING COUNT(se.student_enrolment_id) = (     SELECT MAX(student_count)     FROM (         SELECT COUNT(se2.student_enrolment_id) AS student_count         FROM Student_Enrolment se2         WHERE se2.semester_id = s.semester_id         GROUP BY se2.semester_id     ) AS counts );	student_transcripts_tracking
SELECT department_description  FROM Departments  WHERE department_name LIKE '%the computer%';	student_transcripts_tracking
SELECT d.department_description FROM Departments d JOIN Degree_Programs dp ON d.department_id = dp.department_id JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id JOIN Students s ON se.student_id = s.student_id WHERE s.first_name LIKE '%computer%' OR s.last_name LIKE '%computer%' LIMIT 1;	student_transcripts_tracking
SELECT s.first_name, s.middle_name, s.last_name, s.student_id FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id WHERE se.semester_id IN (     SELECT semester_id     FROM Student_Enrolment     GROUP BY semester_id, student_id     HAVING COUNT(DISTINCT degree_program_id) = 2 );	student_transcripts_tracking
SELECT s.student_id, s.first_name, s.middle_name, s.last_name FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id WHERE se.semester_id IN (     SELECT semester_id     FROM Student_Enrolment     GROUP BY semester_id, student_id     HAVING COUNT(DISTINCT degree_program_id) = 2 );	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM Students JOIN Student_Enrolment ON Students.student_id = Student_Enrolment.student_id JOIN Degree_Programs ON Student_Enrolment.degree_program_id = Degree_Programs.degree_program_id WHERE Degree_Programs.degree_summary_name LIKE '%Bachelor%';	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM Students JOIN Student_Enrolment ON Students.student_id = Student_Enrolment.student_id JOIN Degree_Programs ON Student_Enrolment.degree_program_id = Degree_Programs.degree_program_id WHERE Degree_Programs.degree_summary_name LIKE '%Bachelors%';	student_transcripts_tracking
SELECT dp.degree_summary_name, COUNT(se.student_enrolment_id) AS student_count FROM Degree_Programs dp JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_summary_name ORDER BY student_count DESC LIMIT 1;	student_transcripts_tracking
SELECT dp.degree_summary_name FROM Degree_Programs dp JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_summary_name ORDER BY COUNT(se.student_enrolment_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT dp.degree_program_id, dp.degree_summary_name FROM Degree_Programs dp JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_program_id, dp.degree_summary_name ORDER BY COUNT(se.student_enrolment_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT dp.degree_program_id, dp.degree_summary_description FROM Degree_Programs dp JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_program_id, dp.degree_summary_description ORDER BY COUNT(se.student_enrolment_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT      s.student_id,      s.first_name,      s.middle_name,      s.last_name,      COUNT(se.student_enrolment_id) AS number_of_enrollments FROM      Students s JOIN      Student_Enrolment se ON s.student_id = se.student_id GROUP BY      s.student_id, s.first_name, s.middle_name, s.last_name ORDER BY      number_of_enrollments DESC LIMIT 1;	student_transcripts_tracking
SELECT s.first_name, s.middle_name, s.last_name, s.student_id, COUNT(se.student_enrolment_id) AS number_of_enrollments FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id GROUP BY s.student_id, s.first_name, s.middle_name, s.last_name ORDER BY number_of_enrollments DESC LIMIT 1;	student_transcripts_tracking
SELECT semester_name  FROM Semesters  WHERE semester_id NOT IN (SELECT DISTINCT semester_id FROM Student_Enrolment);	student_transcripts_tracking
SELECT semester_name  FROM Semesters  WHERE semester_id NOT IN (SELECT DISTINCT semester_id FROM Student_Enrolment);	student_transcripts_tracking
SELECT DISTINCT Courses.course_name FROM Courses JOIN Student_Enrolment_Courses ON Courses.course_id = Student_Enrolment_Courses.course_id;	student_transcripts_tracking
SELECT DISTINCT Courses.course_name FROM Courses JOIN Student_Enrolment_Courses ON Courses.course_id = Student_Enrolment_Courses.course_id;	student_transcripts_tracking
SELECT course_name FROM Courses WHERE course_id = (     SELECT course_id     FROM Student_Enrolment_Courses     GROUP BY course_id     ORDER BY COUNT(*) DESC     LIMIT 1 );	student_transcripts_tracking
SELECT course_name FROM Courses WHERE course_id = (     SELECT course_id     FROM Student_Enrolment_Courses     GROUP BY course_id     ORDER BY COUNT(student_course_id) DESC     LIMIT 1 );	student_transcripts_tracking
SELECT s.last_name FROM Students s JOIN Addresses a ON s.current_address_id = a.address_id LEFT JOIN Student_Enrolment se ON s.student_id = se.student_id WHERE a.state_province_county = 'North Carolina' AND se.degree_program_id IS NULL;	student_transcripts_tracking
SELECT DISTINCT s.last_name FROM Students s JOIN Addresses a ON s.permanent_address_id = a.address_id WHERE a.state_province_county = 'North Carolina' AND s.student_id NOT IN (SELECT se.student_id FROM Student_Enrolment se);	student_transcripts_tracking
SELECT T.transcript_date, T.transcript_id FROM Transcripts T JOIN Transcript_Contents TC ON T.transcript_id = TC.transcript_id GROUP BY T.transcript_date, T.transcript_id HAVING COUNT(TC.student_course_id) >= 2;	student_transcripts_tracking
SELECT t.transcript_date, t.transcript_id FROM Transcripts t JOIN Transcript_Contents tc ON t.transcript_id = tc.transcript_id GROUP BY t.transcript_id, t.transcript_date HAVING COUNT(tc.student_course_id) >= 2;	student_transcripts_tracking
SELECT cell_mobile_number  FROM Students  WHERE first_name = 'Timmothy' AND last_name = 'Ward';	student_transcripts_tracking
SELECT cell_mobile_number  FROM Students  WHERE first_name = 'Timmothy' AND last_name = 'Ward';	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM Students ORDER BY date_first_registered LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name  FROM Students  ORDER BY date_first_registered  LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM Students WHERE date_left IS NOT NULL ORDER BY date_left ASC LIMIT 1;	student_transcripts_tracking
SELECT first_name, middle_name, last_name FROM Students WHERE date_first_registered = (SELECT MIN(date_first_registered) FROM Students);	student_transcripts_tracking
SELECT first_name  FROM Students  WHERE current_address_id <> permanent_address_id;	student_transcripts_tracking
SELECT first_name  FROM Students  WHERE current_address_id <> permanent_address_id;	student_transcripts_tracking
SELECT a.address_id, a.line_1, a.line_2, a.line_3, a.city, a.zip_postcode, a.state_province_county, a.country, a.other_address_details FROM Addresses a JOIN Students s ON a.address_id = s.current_address_id GROUP BY a.address_id, a.line_1, a.line_2, a.line_3, a.city, a.zip_postcode, a.state_province_county, a.country, a.other_address_details ORDER BY COUNT(s.student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT a.address_id, a.line_1, a.line_2 FROM Addresses a JOIN Students s ON a.address_id = s.current_address_id OR a.address_id = s.permanent_address_id GROUP BY a.address_id, a.line_1, a.line_2 ORDER BY COUNT(s.student_id) DESC LIMIT 1;	student_transcripts_tracking
SELECT AVG(transcript_date) AS average_transcript_print_date FROM Transcripts;	student_transcripts_tracking
SELECT AVG(transcript_date) AS average_transcript_date FROM Transcripts;	student_transcripts_tracking
SELECT transcript_date, other_details FROM Transcripts ORDER BY transcript_date LIMIT 1;	student_transcripts_tracking
SELECT MIN(transcript_date) AS earliest_transcript_date, other_details FROM Transcripts;	student_transcripts_tracking
SELECT COUNT(*) AS total_transcripts_released FROM Transcripts;	student_transcripts_tracking
SELECT COUNT(*) AS total_transcripts FROM Transcripts;	student_transcripts_tracking
SELECT MAX(transcript_date) AS last_transcript_release_date FROM Transcripts;	student_transcripts_tracking
SELECT MAX(transcript_date) AS last_transcript_released FROM Transcripts;	student_transcripts_tracking
SELECT      sec.course_id AS course_enrollment_id,      COUNT(DISTINCT tc.transcript_id) AS transcript_count FROM      Student_Enrolment_Courses sec JOIN      Transcript_Contents tc ON sec.student_course_id = tc.student_course_id GROUP BY      sec.course_id ORDER BY      transcript_count DESC LIMIT 1;	student_transcripts_tracking
SELECT      SEC.course_id,      COUNT(DISTINCT TC.transcript_id) AS transcript_count FROM      Sections SEC JOIN      Student_Enrolment_Courses SEC_C ON SEC.course_id = SEC_C.course_id JOIN      Transcript_Contents TC ON SEC_C.student_course_id = TC.student_course_id GROUP BY      SEC.course_id ORDER BY      transcript_count DESC LIMIT 1;	student_transcripts_tracking
SELECT t.transcript_id, t.transcript_date FROM Transcripts t JOIN Transcript_Contents tc ON t.transcript_id = tc.transcript_id GROUP BY t.transcript_id, t.transcript_date ORDER BY COUNT(tc.student_course_id) ASC LIMIT 1;	student_transcripts_tracking
SELECT transcript_id, transcript_date FROM Transcripts WHERE transcript_id = (     SELECT transcript_id     FROM Transcript_Contents     GROUP BY transcript_id     ORDER BY COUNT(student_course_id) ASC     LIMIT 1 );	student_transcripts_tracking
SELECT DISTINCT S.semester_name FROM Semesters S JOIN Student_Enrolment SE ON S.semester_id = SE.semester_id JOIN Degree_Programs DP ON SE.degree_program_id = DP.degree_program_id WHERE DP.degree_summary_name IN ('Master', 'Bachelor');	student_transcripts_tracking
SELECT semester_id FROM Student_Enrolment WHERE degree_program_id IN (     SELECT degree_program_id     FROM Degree_Programs     WHERE degree_summary_name IN ('Masters', 'Bachelors') ) GROUP BY semester_id HAVING COUNT(DISTINCT degree_program_id) = 2;	student_transcripts_tracking
SELECT COUNT(DISTINCT current_address_id) AS different_addresses FROM Students;	student_transcripts_tracking
SELECT DISTINCT a.line_1, a.line_2, a.line_3, a.city, a.zip_postcode, a.state_province_county, a.country FROM Addresses a JOIN Students s ON a.address_id = s.current_address_id OR a.address_id = s.permanent_address_id;	student_transcripts_tracking
SELECT * FROM Students ORDER BY last_name DESC, first_name DESC, middle_name DESC;	student_transcripts_tracking
SELECT * FROM Students ORDER BY last_name DESC, first_name DESC;	student_transcripts_tracking
DESCRIBE Sections;	student_transcripts_tracking
SELECT section_description  FROM Sections  WHERE section_name = 'h';	student_transcripts_tracking
SELECT first_name  FROM Students  WHERE permanent_address_id IN (SELECT address_id FROM Addresses WHERE country = 'Haiti')     OR cell_mobile_number = '09700166582';	student_transcripts_tracking
SELECT first_name  FROM Students  WHERE permanent_address_id IN (SELECT address_id FROM Addresses WHERE country = 'Haiti')     OR cell_mobile_number = '09700166582';	student_transcripts_tracking
SELECT Title  FROM Cartoon  ORDER BY Title ASC;	tvshow
SELECT Title FROM Cartoon ORDER BY Title ASC;	tvshow
SELECT Title  FROM Cartoon  WHERE Directed_by = 'Ben Jones';	tvshow
SELECT Title  FROM Cartoon  WHERE Directed_by = 'Ben Jones';	tvshow
SELECT COUNT(*)  FROM Cartoon  WHERE Written_by = 'Joseph Kuhr';	tvshow
SELECT COUNT(*) AS number_of_cartoons FROM Cartoon WHERE Written_by = 'Joseph Kuhr';	tvshow
SELECT Cartoon.Title, Cartoon.Directed_by FROM Cartoon ORDER BY Cartoon.Original_air_date;	tvshow
SELECT Title, Directed_by  FROM Cartoon  ORDER BY Original_air_date;	tvshow
SELECT Title  FROM Cartoon  WHERE Directed_by IN ('Ben Jones', 'Brandon Vietti');	tvshow
SELECT Title  FROM Cartoon  WHERE Directed_by IN ('Ben Jones', 'Brandon Vietti');	tvshow
SELECT Country, COUNT(*) AS Number_of_TV_Channels FROM TV_Channel GROUP BY Country ORDER BY Number_of_TV_Channels DESC LIMIT 1;	tvshow
SELECT Country, COUNT(*) AS Channel_Count FROM TV_Channel GROUP BY Country ORDER BY Channel_Count DESC LIMIT 1;	tvshow
SELECT COUNT(DISTINCT series_name), COUNT(DISTINCT Content)  FROM TV_Channel;	tvshow
SELECT COUNT(DISTINCT series_name) AS different_series, COUNT(DISTINCT Content) AS different_contents FROM TV_Channel;	tvshow
SELECT Content  FROM TV_Channel  WHERE series_name = 'Sky Radio';	tvshow
SELECT Content  FROM TV_Channel  WHERE series_name = 'Sky Radio';	tvshow
SELECT Package_Option  FROM TV_Channel  WHERE series_name = 'Sky Radio';	tvshow
SELECT Package_Option  FROM TV_Channel  WHERE series_name = 'Sky Radio';	tvshow
SELECT COUNT(*) AS NumberOfChannels FROM TV_Channel WHERE Language = 'English';	tvshow
SELECT COUNT(*) AS English_Channel_Count FROM TV_Channel WHERE Language = 'English';	tvshow
SELECT Language, COUNT(DISTINCT id) AS Number_of_TV_Channel FROM TV_Channel GROUP BY Language ORDER BY Number_of_TV_Channel ASC LIMIT 1;	tvshow
SELECT Language, COUNT(DISTINCT id) AS Channel_Count FROM TV_Channel GROUP BY Language ORDER BY Channel_Count ASC LIMIT 1;	tvshow
SELECT Language, COUNT(*) AS Number_of_TV_Channels FROM TV_Channel GROUP BY Language;	tvshow
SELECT Language, COUNT(*) AS Number_of_TV_Channels FROM TV_Channel GROUP BY Language;	tvshow
SELECT TV_Channel.series_name FROM TV_Channel JOIN Cartoon ON TV_Channel.id = Cartoon.Channel WHERE Cartoon.Title = 'The Rise of the Blue Beetle!';	tvshow
SELECT TV_Channel.series_name  FROM TV_Channel  JOIN Cartoon ON TV_Channel.id = Cartoon.Channel  WHERE Cartoon.Title = 'The Rise of the Blue Beetle';	tvshow
SELECT Cartoon.Title  FROM Cartoon  JOIN TV_Channel ON Cartoon.Channel = TV_Channel.id  WHERE TV_Channel.series_name = 'Sky Radio';	tvshow
SELECT Cartoon.Title  FROM Cartoon  JOIN TV_Channel ON Cartoon.Channel = TV_Channel.id  WHERE TV_Channel.series_name = 'Sky Radio';	tvshow
SELECT Episode, Rating  FROM TV_series  ORDER BY Rating DESC;	tvshow
SELECT Episode, Rating  FROM TV_series  ORDER BY Rating DESC;	tvshow
SELECT TV_series.Episode, TV_series.Rating FROM TV_series ORDER BY TV_series.Rating DESC LIMIT 3;	tvshow
SELECT Episode, Rating  FROM TV_series  ORDER BY Rating DESC  LIMIT 3;	tvshow
SELECT MIN(Share) AS Minimum_Share, MAX(Share) AS Maximum_Share FROM TV_series;	tvshow
SELECT MAX(Share) AS Max_Share, MIN(Share) AS Min_Share FROM TV_series;	tvshow
SELECT Air_Date  FROM TV_series  WHERE Episode = 'A Love of a Lifetime';	tvshow
SELECT Air_Date  FROM TV_series  WHERE Episode = 'A Love of a Lifetime';	tvshow
SELECT Weekly_Rank  FROM TV_series  WHERE Episode = 'A Love of a Lifetime';	tvshow
SELECT Weekly_Rank  FROM TV_series  WHERE Episode = 'A Love of a Lifetime';	tvshow
SELECT TV_Channel.series_name FROM TV_Channel JOIN TV_series ON TV_Channel.id = TV_series.Channel WHERE TV_series.Episode = 'A Love of a Lifetime';	tvshow
SELECT TV_Channel.series_name  FROM TV_series  JOIN TV_Channel ON TV_series.Channel = TV_Channel.id  WHERE TV_series.Episode = 'A Love of a Lifetime';	tvshow
SELECT TV_series.Episode  FROM TV_series  JOIN TV_Channel ON TV_series.Channel = TV_Channel.id  WHERE TV_Channel.series_name = 'Sky Radio';	tvshow
SELECT Episode  FROM TV_series  WHERE Channel = (SELECT id FROM TV_Channel WHERE series_name = 'Sky Radio');	tvshow
SELECT Directed_by, COUNT(*) AS number_of_cartoons FROM Cartoon GROUP BY Directed_by;	tvshow
SELECT Directed_by, COUNT(*) AS cartoon_count FROM Cartoon GROUP BY Directed_by;	tvshow
SELECT Production_code, Channel  FROM Cartoon  ORDER BY Original_air_date DESC  LIMIT 1;	tvshow
SELECT Production_code, Channel  FROM Cartoon  ORDER BY Original_air_date DESC  LIMIT 1;	tvshow
SELECT Package_Option, series_name  FROM TV_Channel  WHERE Hight_definition_TV = 'Yes';	tvshow
SELECT Package_Option, series_name  FROM TV_Channel  WHERE Hight_definition_TV = 'Yes';	tvshow
SELECT DISTINCT TV_Channel.Country FROM TV_Channel JOIN Cartoon ON TV_Channel.id = Cartoon.Channel WHERE Cartoon.Written_by = 'Todd Casey';	tvshow
SELECT DISTINCT TV_Channel.Country FROM Cartoon JOIN TV_Channel ON Cartoon.Channel = TV_Channel.id WHERE Cartoon.Written_by = 'Todd Casey';	tvshow
SELECT DISTINCT Country FROM TV_Channel WHERE id NOT IN (     SELECT Channel     FROM Cartoon     WHERE Written_by = 'Todd Casey' );	tvshow
SELECT DISTINCT Country  FROM TV_Channel  WHERE id NOT IN (     SELECT Channel      FROM Cartoon      WHERE Written_by = 'Todd Casey' );	tvshow
SELECT DISTINCT TC.series_name, TC.Country FROM TV_Channel TC JOIN Cartoon C ON TC.id = C.Channel WHERE C.Directed_by IN ('Ben Jones', 'Michael Chang');	tvshow
SELECT DISTINCT TC.series_name, TC.Country FROM TV_Channel TC JOIN Cartoon C ON TC.id = C.Channel WHERE C.Directed_by IN ('Ben Jones', 'Michael Chang');	tvshow
SELECT Pixel_aspect_ratio_PAR, Country  FROM TV_Channel  WHERE Language <> 'English';	tvshow
SELECT Pixel_aspect_ratio_PAR, Country FROM TV_Channel WHERE Language <> 'English';	tvshow
SELECT id  FROM TV_Channel  WHERE Country IN (     SELECT Country      FROM TV_Channel      GROUP BY Country      HAVING COUNT(*) > 2 );	tvshow
SELECT id FROM TV_Channel WHERE id IN (     SELECT Channel     FROM TV_series     GROUP BY Channel     HAVING COUNT(*) > 2 );	tvshow
SELECT id  FROM TV_Channel  WHERE id NOT IN (     SELECT DISTINCT Channel      FROM Cartoon      WHERE Directed_by = 'Ben Jones' );	tvshow
SELECT id  FROM TV_Channel  WHERE id NOT IN (     SELECT DISTINCT Channel      FROM Cartoon      WHERE Directed_by = 'Ben Jones' );	tvshow
SELECT DISTINCT TV_Channel.Package_Option FROM TV_Channel WHERE TV_Channel.id NOT IN (     SELECT Cartoon.Channel     FROM Cartoon     WHERE Cartoon.Directed_by = 'Ben Jones' );	tvshow
SELECT DISTINCT Package_Option  FROM TV_Channel  WHERE id NOT IN (     SELECT DISTINCT Channel      FROM Cartoon      WHERE Directed_by = 'Ben Jones' );	tvshow
SELECT COUNT(*) AS Total_Poker_Players FROM poker_player;	poker_player
SELECT COUNT(*) AS NumberOfPokerPlayers FROM poker_player;	poker_player
SELECT Earnings  FROM poker_player  ORDER BY Earnings DESC;	poker_player
SELECT Earnings  FROM poker_player  ORDER BY Earnings DESC;	poker_player
SELECT pp.Final_Table_Made, pp.Best_Finish FROM poker_player pp;	poker_player
SELECT pp.Poker_Player_ID, p.Name, pp.Final_Table_Made, pp.Best_Finish FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID;	poker_player
SELECT AVG(Earnings) AS Average_Earnings FROM poker_player;	poker_player
SELECT AVG(Earnings) AS Average_Earnings FROM poker_player;	poker_player
SELECT Money_Rank  FROM poker_player  WHERE Earnings = (SELECT MAX(Earnings) FROM poker_player);	poker_player
SELECT Money_Rank  FROM poker_player  WHERE Earnings = (SELECT MAX(Earnings) FROM poker_player);	poker_player
SELECT MAX(Final_Table_Made) AS Max_Final_Tables FROM poker_player WHERE Earnings < 200000;	poker_player
SELECT MAX(Final_Table_Made) AS Max_Final_Tables FROM poker_player WHERE Earnings < 200000;	poker_player
SELECT Name FROM people;	poker_player
SELECT Name FROM people;	poker_player
SELECT p.Name  FROM people p  JOIN poker_player pp ON p.People_ID = pp.People_ID  WHERE pp.Earnings > 300000;	poker_player
SELECT p.Name FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID WHERE pp.Earnings > 300000;	poker_player
SELECT p.Name FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID ORDER BY pp.Final_Table_Made ASC;	poker_player
SELECT p.Name FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID ORDER BY pp.Final_Table_Made ASC;	poker_player
SELECT p.Birth_Date FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID WHERE pp.Earnings = (SELECT MIN(Earnings) FROM poker_player);	poker_player
SELECT p.Birth_Date FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID ORDER BY pp.Earnings ASC LIMIT 1;	poker_player
SELECT pp.Money_Rank FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID WHERE p.Height = (SELECT MAX(Height) FROM people);	poker_player
SELECT pp.Money_Rank FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID WHERE p.Height = (SELECT MAX(Height) FROM people);	poker_player
SELECT AVG(pp.Earnings) AS Average_Earnings FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID WHERE p.Height > 200;	poker_player
SELECT AVG(pp.Earnings) AS Average_Earnings FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID WHERE p.Height > 200;	poker_player
SELECT p.Name FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID ORDER BY pp.Earnings DESC;	poker_player
SELECT p.Name  FROM people p  JOIN poker_player pp ON p.People_ID = pp.People_ID  ORDER BY pp.Earnings DESC;	poker_player
SELECT p.Nationality, COUNT(*) AS Number_of_People FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID GROUP BY p.Nationality;	poker_player
SELECT p.Nationality, COUNT(*) AS Number_of_People FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID GROUP BY p.Nationality;	poker_player
SELECT Nationality, COUNT(*) AS Count FROM people GROUP BY Nationality ORDER BY Count DESC LIMIT 1;	poker_player
SELECT Nationality FROM people GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1;	poker_player
SELECT p.Nationality FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID GROUP BY p.Nationality HAVING COUNT(p.People_ID) >= 2;	poker_player
SELECT p.Nationality FROM people p JOIN poker_player pp ON p.People_ID = pp.People_ID GROUP BY p.Nationality HAVING COUNT(p.People_ID) >= 2;	poker_player
SELECT p.Name, p.Birth_Date FROM people p ORDER BY p.Name ASC;	poker_player
SELECT p.Name, p.Birth_Date FROM people p ORDER BY p.Name ASC;	poker_player
SELECT Name  FROM people  WHERE Nationality <> 'Russia';	poker_player
SELECT Name  FROM people  WHERE Nationality <> 'Russia';	poker_player
SELECT Name  FROM people  WHERE People_ID NOT IN (SELECT People_ID FROM poker_player);	poker_player
SELECT Name  FROM people  WHERE People_ID NOT IN (SELECT People_ID FROM poker_player);	poker_player
SELECT COUNT(DISTINCT Nationality) AS Distinct_Nationalities FROM people;	poker_player
SELECT COUNT(DISTINCT Nationality) AS NumberOfDifferentNationalities FROM people;	poker_player
SELECT COUNT(DISTINCT state) AS number_of_states FROM AREA_CODE_STATE;	voter_1
SELECT contestant_number, contestant_name  FROM CONTESTANTS  ORDER BY contestant_name DESC;	voter_1
SELECT vote_id, phone_number, state FROM VOTES;	voter_1
SELECT MAX(area_code) AS max_area_code, MIN(area_code) AS min_area_code FROM AREA_CODE_STATE;	voter_1
SELECT MAX(created) AS last_date_created FROM VOTES WHERE state = 'CA';	voter_1
SELECT contestant_name  FROM CONTESTANTS  WHERE contestant_name <> 'Jessie Alloway';	voter_1
SELECT DISTINCT state, created FROM VOTES;	voter_1
SELECT C.contestant_number, C.contestant_name FROM CONTESTANTS C JOIN VOTES V ON C.contestant_number = V.contestant_number GROUP BY C.contestant_number, C.contestant_name HAVING COUNT(V.vote_id) >= 2;	voter_1
SELECT c.contestant_number, c.contestant_name FROM CONTESTANTS c JOIN (     SELECT contestant_number, COUNT(*) AS vote_count     FROM VOTES     GROUP BY contestant_number ) v ON c.contestant_number = v.contestant_number ORDER BY v.vote_count ASC LIMIT 1;	voter_1
SELECT COUNT(*) AS number_of_votes FROM VOTES WHERE state IN ('NY', 'CA');	voter_1
SELECT COUNT(*) AS contestants_not_voted FROM CONTESTANTS WHERE contestant_number NOT IN (SELECT DISTINCT contestant_number FROM VOTES);	voter_1
SELECT ac.area_code FROM AREA_CODE_STATE ac JOIN VOTES v ON ac.state = v.state GROUP BY ac.area_code ORDER BY COUNT(v.vote_id) DESC LIMIT 1;	voter_1
SELECT VOTES.created, VOTES.state, VOTES.phone_number FROM VOTES JOIN CONTESTANTS ON VOTES.contestant_number = CONTESTANTS.contestant_number WHERE CONTESTANTS.contestant_name = 'Tabatha Gehling';	voter_1
SELECT DISTINCT acs.area_code FROM AREA_CODE_STATE acs JOIN VOTES v1 ON acs.state = v1.state JOIN CONTESTANTS c1 ON v1.contestant_number = c1.contestant_number JOIN VOTES v2 ON v1.phone_number = v2.phone_number AND v1.state = v2.state JOIN CONTESTANTS c2 ON v2.contestant_number = c2.contestant_number WHERE c1.contestant_name = 'Tabatha Gehling' AND c2.contestant_name = 'Kelly Clauss';	voter_1
SELECT contestant_name  FROM CONTESTANTS  WHERE contestant_name LIKE '%Al%';	voter_1
SELECT Name  FROM country  WHERE IndepYear > 1950;	world_1
SELECT Name FROM country WHERE IndepYear > 1950;	world_1
SELECT COUNT(*)  FROM country  WHERE GovernmentForm LIKE '%republic%';	world_1
SELECT COUNT(*)  FROM country  WHERE GovernmentForm LIKE '%republic%';	world_1
SELECT SUM(SurfaceArea) AS TotalSurfaceArea FROM country WHERE Region = 'Caribbean';	world_1
SELECT SUM(SurfaceArea) AS TotalSurfaceArea FROM country WHERE Region = 'Caribbean';	world_1
SELECT Continent  FROM country  WHERE Code = 'AIA';	world_1
SELECT Continent  FROM country  WHERE Code = (SELECT Code FROM country WHERE Name = 'Anguilla');	world_1
SELECT Region  FROM country  WHERE Code = (SELECT CountryCode FROM city WHERE Name = 'Kabul');	world_1
SELECT Region  FROM country  WHERE Code = (SELECT CountryCode FROM city WHERE Name = 'Kabul');	world_1
SELECT Language  FROM countrylanguage  WHERE CountryCode = (SELECT Code FROM country WHERE Name = 'Aruba')  ORDER BY Percentage DESC  LIMIT 1;	world_1
SELECT Language  FROM countrylanguage  WHERE CountryCode = 'AB' AND IsOfficial = 'T';	world_1
SELECT Population, LifeExpectancy  FROM country  WHERE Name = 'Brazil';	world_1
SELECT Population, LifeExpectancy  FROM country  WHERE Name = 'Brazil';	world_1
SELECT Region, Population  FROM country  WHERE Name = 'Angola';	world_1
SELECT c.Region, c.Population  FROM country c  WHERE c.Name = 'Angola';	world_1
SELECT AVG(LifeExpectancy) AS AverageLifeExpectancy FROM country WHERE Region = 'Central Africa';	world_1
SELECT AVG(LifeExpectancy) AS AverageLifeExpectancy FROM country WHERE Region = 'Central Africa';	world_1
SELECT Name  FROM country  WHERE Region = 'Asia'  ORDER BY LifeExpectancy ASC  LIMIT 1;	world_1
SELECT Name  FROM country  WHERE Continent = 'Asia'  ORDER BY LifeExpectancy ASC  LIMIT 1;	world_1
SELECT SUM(c.Population) AS TotalPopulation, MAX(c.GNP) AS MaxGNP FROM country c WHERE c.Region = 'Asia';	world_1
SELECT SUM(c.Population) AS TotalPopulation, MAX(c.GNP) AS LargestGNP FROM country c WHERE c.Continent = 'Asia';	world_1
SELECT AVG(LifeExpectancy) AS AverageLifeExpectancy FROM country WHERE Continent = 'Africa' AND GovernmentForm LIKE '%Republic%';	world_1
SELECT AVG(LifeExpectancy) AS AverageLifeExpectancy FROM country WHERE Region = 'Africa' AND GovernmentForm LIKE '%Republic%';	world_1
SELECT SUM(SurfaceArea) AS TotalSurfaceArea FROM country WHERE Continent IN ('Asia', 'Europe');	world_1
SELECT SUM(SurfaceArea) AS TotalSurfaceArea FROM country WHERE Continent IN ('Asia', 'Europe');	world_1
SELECT SUM(Population) AS TotalPopulation FROM city WHERE District = 'Gelderland';	world_1
SELECT SUM(Population) AS TotalPopulation FROM city WHERE District = 'Gelderland';	world_1
SELECT AVG(GNP) AS Average_GNP, SUM(Population) AS Total_Population FROM country WHERE GovernmentForm = 'US territory';	world_1
SELECT AVG(GNP) AS Mean_GNP, SUM(Population) AS Total_Population FROM country WHERE Name IN (SELECT DISTINCT Name FROM country WHERE Code IN ('USA', 'PR', 'GU', 'VI', 'MP', 'AS', 'FM', 'MH', 'PW'));	world_1
SELECT COUNT(DISTINCT Language) AS UniqueLanguages FROM countrylanguage;	world_1
SELECT COUNT(DISTINCT Language) AS DistinctLanguages FROM countrylanguage;	world_1
SELECT COUNT(DISTINCT GovernmentForm) AS NumberOfGovernmentTypes FROM country WHERE Region = 'Africa';	world_1
SELECT COUNT(DISTINCT GovernmentForm) AS DifferentFormsOfGovernment FROM country WHERE Continent = 'Africa';	world_1
SELECT COUNT(*) AS TotalLanguages FROM countrylanguage WHERE CountryCode = (SELECT Code FROM country WHERE Name = 'Aruba');	world_1
SELECT COUNT(*) AS NumberOfLanguages FROM countrylanguage WHERE CountryCode = (SELECT Code FROM country WHERE Name = 'Aruba');	world_1
SELECT COUNT(*)  FROM countrylanguage  WHERE CountryCode = 'AF' AND IsOfficial = 'T';	world_1
SELECT COUNT(*)  FROM countrylanguage  WHERE CountryCode = 'AF' AND IsOfficial = 'T';	world_1
SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name ORDER BY COUNT(cl.Language) DESC LIMIT 1;	world_1
SELECT cl.CountryCode, c.Name FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code GROUP BY cl.CountryCode ORDER BY COUNT(cl.Language) DESC LIMIT 1;	world_1
SELECT c.Continent FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code GROUP BY c.Continent ORDER BY COUNT(DISTINCT cl.Language) DESC LIMIT 1;	world_1
SELECT c.Continent, COUNT(cl.Language) AS LanguageCount FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Continent ORDER BY LanguageCount DESC LIMIT 1;	world_1
SELECT COUNT(DISTINCT cl1.CountryCode) AS CountryCount FROM countrylanguage cl1 JOIN countrylanguage cl2 ON cl1.CountryCode = cl2.CountryCode WHERE cl1.Language = 'English' AND cl2.Language = 'Dutch';	world_1
SELECT COUNT(DISTINCT cl.CountryCode) AS NumberOfNations FROM countrylanguage cl WHERE cl.Language IN ('English', 'Dutch') GROUP BY cl.CountryCode HAVING COUNT(DISTINCT cl.Language) = 2;	world_1
SELECT c.Name  FROM country c JOIN countrylanguage cl1 ON c.Code = cl1.CountryCode AND cl1.Language = 'English' JOIN countrylanguage cl2 ON c.Code = cl2.CountryCode AND cl2.Language = 'French';	world_1
SELECT c.Name FROM country c JOIN countrylanguage cl1 ON c.Code = cl1.CountryCode AND cl1.Language = 'English' JOIN countrylanguage cl2 ON c.Code = cl2.CountryCode AND cl2.Language = 'French';	world_1
SELECT c.Name FROM country c JOIN countrylanguage cl1 ON c.Code = cl1.CountryCode AND cl1.Language = 'English' AND cl1.IsOfficial = 'T' JOIN countrylanguage cl2 ON c.Code = cl2.CountryCode AND cl2.Language = 'French' AND cl2.IsOfficial = 'T';	world_1
SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.IsOfficial = 'T' AND (cl.Language = 'English' OR cl.Language = 'French') GROUP BY c.Name HAVING COUNT(DISTINCT cl.Language) = 2;	world_1
SELECT COUNT(DISTINCT c.Continent) AS distinct_continents FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code WHERE cl.Language = 'Chinese';	world_1
SELECT COUNT(DISTINCT c.Continent) AS NumberOfContinents FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code WHERE cl.Language = 'Chinese';	world_1
SELECT DISTINCT c.Region FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language IN ('English', 'Dutch');	world_1
SELECT DISTINCT c.Region FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language IN ('Dutch', 'English');	world_1
SELECT DISTINCT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.IsOfficial = 'T' AND (cl.Language = 'English' OR cl.Language = 'Dutch');	world_1
SELECT DISTINCT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.IsOfficial = 'T' AND (cl.Language = 'English' OR cl.Language = 'Dutch');	world_1
SELECT Language FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code WHERE c.Continent = 'Asia' GROUP BY cl.Language ORDER BY SUM(cl.Percentage) DESC LIMIT 1;	world_1
SELECT Language FROM countrylanguage WHERE CountryCode IN (     SELECT Code     FROM country     WHERE Region = 'Asia' ) GROUP BY Language ORDER BY COUNT(DISTINCT CountryCode) DESC LIMIT 1;	world_1
SELECT cl.Language FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code WHERE cl.IsOfficial = 'T' AND c.GovernmentForm LIKE '%Republic%' GROUP BY cl.Language HAVING COUNT(DISTINCT c.Code) = 1;	world_1
SELECT cl.Language FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code WHERE c.GovernmentForm = 'Republic' GROUP BY cl.Language HAVING COUNT(DISTINCT c.Code) = 1;	world_1
SELECT c.Name FROM city c JOIN country co ON c.CountryCode = co.Code JOIN countrylanguage cl ON co.Code = cl.CountryCode WHERE cl.Language = 'English' ORDER BY c.Population DESC LIMIT 1;	world_1
SELECT c.Name FROM city c JOIN country co ON c.CountryCode = co.Code JOIN countrylanguage cl ON co.Code = cl.CountryCode WHERE cl.Language = 'English' ORDER BY c.Population DESC LIMIT 1;	world_1
SELECT Name, Population, LifeExpectancy  FROM country  WHERE Continent = 'Asia'  ORDER BY SurfaceArea DESC  LIMIT 1;	world_1
SELECT Name, Population, LifeExpectancy  FROM country  WHERE Continent = 'Asia'  ORDER BY SurfaceArea DESC  LIMIT 1;	world_1
SELECT AVG(c.LifeExpectancy) AS AverageLifeExpectancy FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.IsOfficial = 'T' AND cl.Language = 'English' );	world_1
SELECT AVG(c.LifeExpectancy) AS MeanLifeExpectancy FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.IsOfficial = 'T' AND cl.Language = 'English' );	world_1
SELECT SUM(c.Population) AS TotalPopulation FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.Language = 'English' );	world_1
SELECT SUM(Population) AS TotalPopulation FROM country WHERE Code NOT IN (     SELECT CountryCode     FROM countrylanguage     WHERE Language = 'English' );	world_1
SELECT cl.Language  FROM country c  JOIN countrylanguage cl ON c.Code = cl.CountryCode  WHERE c.HeadOfState = 'Beatrix' AND cl.IsOfficial = 'T';	world_1
SELECT cl.Language  FROM country c  JOIN countrylanguage cl ON c.Code = cl.CountryCode  WHERE c.HeadOfState = 'Beatrix' AND cl.IsOfficial = 'T';	world_1
SELECT COUNT(DISTINCT Language) AS TotalUniqueOfficialLanguages FROM countrylanguage WHERE CountryCode IN (     SELECT Code     FROM country     WHERE IndepYear < 1930 ) AND IsOfficial = 'T';	world_1
SELECT COUNT(DISTINCT cl.Language) AS TotalDistinctOfficialLanguages FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE c.IndepYear < 1930 AND cl.IsOfficial = 'T';	world_1
SELECT Name  FROM country  WHERE SurfaceArea > (SELECT MAX(SurfaceArea) FROM country WHERE Region = 'Europe');	world_1
SELECT Name  FROM country  WHERE SurfaceArea > (SELECT MAX(SurfaceArea) FROM country WHERE Region = 'Europe');	world_1
SELECT c.Name  FROM country c  WHERE c.Continent = 'Africa'  AND c.Population < (SELECT MAX(Population) FROM country WHERE Continent = 'Asia');	world_1
SELECT Name  FROM country  WHERE Continent = 'Africa'  AND Population < (SELECT MIN(Population) FROM country WHERE Continent = 'Asia');	world_1
SELECT Name  FROM country  WHERE Continent = 'Asia'  AND Population > (SELECT MAX(Population) FROM country WHERE Continent = 'Africa');	world_1
SELECT Name  FROM country  WHERE Continent = 'Asia'  AND Population > (SELECT MAX(Population) FROM country WHERE Continent = 'Africa');	world_1
SELECT c.Code FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.Language = 'English' );	world_1
SELECT DISTINCT c.Code FROM country c LEFT JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language != 'English' OR cl.Language IS NULL;	world_1
SELECT DISTINCT cl.CountryCode FROM countrylanguage cl WHERE cl.Language <> 'English';	world_1
SELECT DISTINCT cl.CountryCode FROM countrylanguage cl WHERE cl.Language <> 'English';	world_1
SELECT c.Code FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.Language = 'English' ) AND c.GovernmentForm NOT LIKE 'Republic';	world_1
SELECT c.Code FROM country c WHERE c.Code NOT IN (     SELECT cl.CountryCode     FROM countrylanguage cl     WHERE cl.Language = 'English' ) AND c.GovernmentForm NOT LIKE '%Republic%';	world_1
SELECT city.Name  FROM city  JOIN country ON city.CountryCode = country.Code  JOIN countrylanguage ON country.Code = countrylanguage.CountryCode  WHERE country.Continent = 'Europe'  AND countrylanguage.Language = 'English'  AND countrylanguage.IsOfficial = 'F'  AND countrylanguage.Percentage > 0;	world_1
SELECT c.Name  FROM city c JOIN country co ON c.CountryCode = co.Code JOIN countrylanguage cl ON co.Code = cl.CountryCode WHERE co.Continent = 'Europe' AND cl.Language = 'English' AND cl.IsOfficial = 'F';	world_1
SELECT DISTINCT c.Name  FROM city c JOIN country co ON c.CountryCode = co.Code JOIN countrylanguage cl ON co.Code = cl.CountryCode WHERE cl.Language = 'Chinese' AND cl.IsOfficial = 'T' AND co.Continent = 'Asia';	world_1
SELECT DISTINCT c.Name FROM city c JOIN country co ON c.CountryCode = co.Code JOIN countrylanguage cl ON co.Code = cl.CountryCode WHERE co.Region = 'Asia' AND cl.Language = 'Chinese' AND cl.IsOfficial = 'T';	world_1
SELECT Name, IndepYear, SurfaceArea  FROM country  WHERE Population = (SELECT MIN(Population) FROM country);	world_1
SELECT Name, IndepYear, SurfaceArea  FROM country  WHERE Population = (SELECT MIN(Population) FROM country);	world_1
SELECT Population, Name, HeadOfState  FROM country  WHERE SurfaceArea = (SELECT MAX(SurfaceArea) FROM country);	world_1
SELECT Name, Population, HeadOfState  FROM country  WHERE SurfaceArea = (SELECT MAX(SurfaceArea) FROM country);	world_1
SELECT c.Name AS CountryName, COUNT(cl.Language) AS NumberOfLanguages FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name HAVING COUNT(cl.Language) >= 3;	world_1
SELECT c.Name, COUNT(cl.Language) AS NumberOfLanguages FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name HAVING COUNT(cl.Language) > 2;	world_1
SELECT District, COUNT(*) AS CityCount FROM city WHERE Population > (SELECT AVG(Population) FROM city) GROUP BY District;	world_1
SELECT District, COUNT(*) AS CityCount FROM city WHERE Population > (SELECT AVG(Population) FROM city) GROUP BY District;	world_1
SELECT GovernmentForm, Population FROM country WHERE LifeExpectancy > 72;	world_1
SELECT GovernmentForm, SUM(Population) AS TotalPopulation FROM country WHERE LifeExpectancy > 72 GROUP BY GovernmentForm;	world_1
SELECT Continent, AVG(LifeExpectancy) AS AverageLifeExpectancy, SUM(Population) AS TotalPopulation FROM country GROUP BY Continent HAVING AVG(LifeExpectancy) < 72;	world_1
SELECT Continent,         SUM(Population) AS TotalPopulation,         AVG(LifeExpectancy) AS AverageLifeExpectancy FROM country WHERE LifeExpectancy < 72 GROUP BY Continent;	world_1
SELECT Name, SurfaceArea  FROM country  ORDER BY SurfaceArea DESC  LIMIT 5;	world_1
SELECT Name, SurfaceArea  FROM country  ORDER BY SurfaceArea DESC  LIMIT 5;	world_1
SELECT Name  FROM country  ORDER BY Population DESC  LIMIT 3;	world_1
SELECT Name  FROM country  ORDER BY Population DESC  LIMIT 3;	world_1
SELECT Name  FROM country  ORDER BY Population  LIMIT 3;	world_1
SELECT Name  FROM country  ORDER BY Population ASC  LIMIT 3;	world_1
SELECT COUNT(*) AS NumberOfCountries FROM country WHERE Region = 'Asia';	world_1
SELECT COUNT(*)  FROM country  WHERE Region = 'Asia';	world_1
SELECT Name  FROM country  WHERE Continent = 'Europe' AND Population = 80000;	world_1
SELECT Name  FROM country  WHERE Region = 'Europe' AND Population = 80000;	world_1
SELECT SUM(Population) AS TotalPopulation, AVG(SurfaceArea) AS AverageArea FROM country WHERE Continent = 'North America' AND SurfaceArea > 3000;	world_1
SELECT SUM(Population) AS TotalPopulation, AVG(SurfaceArea) AS AverageSurfaceArea FROM country WHERE Region = 'North America' AND SurfaceArea > 3000;	world_1
SELECT Name  FROM city  WHERE Population BETWEEN 160000 AND 900000;	world_1
SELECT Name  FROM city  WHERE Population BETWEEN 160000 AND 900000;	world_1
SELECT Language FROM countrylanguage GROUP BY Language ORDER BY COUNT(DISTINCT CountryCode) DESC LIMIT 1;	world_1
SELECT Language FROM countrylanguage GROUP BY Language ORDER BY COUNT(DISTINCT CountryCode) DESC LIMIT 1;	world_1
SELECT cl.CountryCode, cl.Language, MAX(cl.Percentage) AS MaxPercentage FROM countrylanguage cl JOIN country c ON cl.CountryCode = c.Code GROUP BY cl.CountryCode ORDER BY MaxPercentage DESC;	world_1
SELECT c.Code, cl.Language FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Percentage = (     SELECT MAX(Percentage)     FROM countrylanguage cl2     WHERE cl2.CountryCode = c.Code ) ORDER BY c.Code;	world_1
SELECT COUNT(*) AS TotalCountries FROM countrylanguage WHERE Language = 'Spanish' AND Percentage = (     SELECT MAX(Percentage)     FROM countrylanguage     WHERE Language = 'Spanish' );	world_1
SELECT COUNT(*)  FROM countrylanguage  WHERE Language = 'Spanish' AND IsOfficial = 'T';	world_1
SELECT cl.CountryCode FROM countrylanguage cl WHERE cl.Language = 'Spanish' ORDER BY cl.Percentage DESC;	world_1
SELECT cl.CountryCode FROM countrylanguage cl WHERE cl.Language = 'Spanish' AND cl.Percentage > 50;	world_1
SELECT COUNT(*) AS Number_of_Conductors FROM conductor;	orchestra
SELECT COUNT(*) AS Number_of_Conductors FROM conductor;	orchestra
SELECT Name FROM conductor ORDER BY Age ASC;	orchestra
SELECT Name  FROM conductor  ORDER BY Age;	orchestra
SELECT Name  FROM conductor  WHERE Nationality <> 'USA';	orchestra
SELECT Name  FROM conductor  WHERE Nationality <> 'USA';	orchestra
SELECT Record_Company  FROM orchestra  ORDER BY Year_of_Founded DESC;	orchestra
SELECT Record_Company  FROM orchestra  ORDER BY Year_of_Founded DESC;	orchestra
SELECT AVG(Attendance) AS Average_Attendance FROM show;	orchestra
SELECT AVG(Attendance) AS Average_Attendance FROM show;	orchestra
SELECT MAX(Share) AS Max_Share, MIN(Share) AS Min_Share FROM performance WHERE Type <> 'Live final';	orchestra
SELECT MAX(CAST(Share AS FLOAT)) AS Max_Share, MIN(CAST(Share AS FLOAT)) AS Min_Share FROM performance WHERE Type <> 'Live final';	orchestra
SELECT COUNT(DISTINCT Nationality) AS Different_Nationalities FROM conductor;	orchestra
SELECT COUNT(DISTINCT Nationality) AS Different_Nationalities FROM conductor;	orchestra
SELECT Name  FROM conductor  ORDER BY Year_of_Work DESC;	orchestra
SELECT Name  FROM conductor  ORDER BY Year_of_Work DESC;	orchestra
SELECT Name  FROM conductor  WHERE Year_of_Work = (SELECT MAX(Year_of_Work) FROM conductor);	orchestra
SELECT Name  FROM conductor  ORDER BY Year_of_Work DESC  LIMIT 1;	orchestra
SELECT c.Name AS Conductor_Name, o.Orchestra AS Orchestra_Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID;	orchestra
SELECT conductor.Name, orchestra.Orchestra FROM conductor JOIN orchestra ON conductor.Conductor_ID = orchestra.Conductor_ID;	orchestra
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name HAVING COUNT(DISTINCT o.Orchestra_ID) > 1;	orchestra
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name HAVING COUNT(DISTINCT o.Orchestra_ID) > 1;	orchestra
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name ORDER BY COUNT(o.Orchestra_ID) DESC LIMIT 1;	orchestra
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name ORDER BY COUNT(o.Orchestra_ID) DESC LIMIT 1;	orchestra
SELECT DISTINCT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID WHERE o.Year_of_Founded > 2008;	orchestra
SELECT DISTINCT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID WHERE o.Year_of_Founded > 2008;	orchestra
SELECT Record_Company, COUNT(Orchestra_ID) AS Number_of_Orchestras FROM orchestra GROUP BY Record_Company;	orchestra
SELECT Record_Company, COUNT(*) AS Number_of_Orchestras FROM orchestra GROUP BY Record_Company;	orchestra
SELECT Major_Record_Format, COUNT(*) AS Count FROM orchestra GROUP BY Major_Record_Format ORDER BY Count ASC;	orchestra
SELECT Major_Record_Format, COUNT(*) AS Frequency FROM orchestra GROUP BY Major_Record_Format ORDER BY Frequency DESC;	orchestra
SELECT Record_Company, COUNT(*) AS Orchestra_Count FROM orchestra GROUP BY Record_Company ORDER BY Orchestra_Count DESC LIMIT 1;	orchestra
SELECT Record_Company, COUNT(*) AS Orchestra_Count FROM orchestra GROUP BY Record_Company ORDER BY Orchestra_Count DESC LIMIT 1;	orchestra
SELECT Orchestra  FROM orchestra  WHERE Orchestra_ID NOT IN (SELECT Orchestra_ID FROM performance);	orchestra
SELECT Orchestra  FROM orchestra  WHERE Orchestra_ID NOT IN (SELECT DISTINCT Orchestra_ID FROM performance);	orchestra
SELECT DISTINCT o.Record_Company FROM orchestra o WHERE o.Year_of_Founded < 2003    OR o.Year_of_Founded > 2003;	orchestra
SELECT DISTINCT o1.Record_Company FROM orchestra o1 JOIN orchestra o2 ON o1.Record_Company = o2.Record_Company WHERE o1.Year_of_Founded < 2003 AND o2.Year_of_Founded >= 2003;	orchestra
SELECT COUNT(*)  FROM orchestra  WHERE Major_Record_Format IN ('CD', 'DVD');	orchestra
SELECT COUNT(*) AS NumberOfOrchestras FROM orchestra WHERE Major_Record_Format IN ('CD', 'DVD');	orchestra
SELECT DISTINCT o.Year_of_Founded FROM orchestra o JOIN performance p ON o.Orchestra_ID = p.Orchestra_ID GROUP BY o.Year_of_Founded HAVING COUNT(p.Performance_ID) > 1;	orchestra
SELECT DISTINCT o.Year_of_Founded FROM orchestra o JOIN performance p ON o.Orchestra_ID = p.Orchestra_ID GROUP BY o.Year_of_Founded HAVING COUNT(p.Performance_ID) > 1;	orchestra
SELECT COUNT(*) AS high_schooler_count FROM Highschooler WHERE grade = 12;	network_1
SELECT COUNT(*) AS highschooler_count FROM Highschooler WHERE grade = 12;	network_1
SELECT name, grade FROM Highschooler;	network_1
SELECT name, grade FROM Highschooler;	network_1
SELECT grade FROM Highschooler;	network_1
SELECT name, grade FROM Highschooler;	network_1
SELECT grade FROM Highschooler WHERE name = 'Kyle';	network_1
SELECT grade FROM Highschooler WHERE name = 'Kyle';	network_1
SELECT name  FROM Highschooler  WHERE grade = 10;	network_1
SELECT name  FROM Highschooler  WHERE grade = 10;	network_1
SELECT ID FROM Highschooler WHERE name = 'Kyle';	network_1
SELECT ID FROM Highschooler WHERE name = 'Kyle';	network_1
SELECT COUNT(*)  FROM Highschooler  WHERE grade IN (9, 10);	network_1
SELECT COUNT(*)  FROM Highschooler  WHERE grade IN (9, 10);	network_1
SELECT grade, COUNT(*) AS number_of_highschoolers FROM Highschooler GROUP BY grade;	network_1
SELECT grade, COUNT(*) AS highschooler_count FROM Highschooler GROUP BY grade;	network_1
SELECT grade FROM Highschooler GROUP BY grade ORDER BY COUNT(*) DESC LIMIT 1;	network_1
SELECT grade FROM Highschooler GROUP BY grade ORDER BY COUNT(*) DESC LIMIT 1;	network_1
SELECT grade FROM Highschooler GROUP BY grade HAVING COUNT(ID) >= 4;	network_1
SELECT grade FROM Highschooler GROUP BY grade HAVING COUNT(*) >= 4;	network_1
SELECT f.student_id, COUNT(f.friend_id) AS number_of_friends FROM Friend f GROUP BY f.student_id;	network_1
SELECT h.name, COUNT(f.friend_id) AS friend_count FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name;	network_1
SELECT h.name, COUNT(f.friend_id) AS number_of_friends FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id WHERE h.grade = 12 GROUP BY h.ID, h.name;	network_1
SELECT h.name, COUNT(f.friend_id) AS friend_count FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name;	network_1
SELECT h.name FROM Highschooler h JOIN (     SELECT student_id, COUNT(friend_id) AS friend_count     FROM Friend     GROUP BY student_id ) f ON h.ID = f.student_id ORDER BY f.friend_count DESC LIMIT 1;	network_1
SELECT h.name FROM Highschooler h JOIN (     SELECT student_id, COUNT(friend_id) AS friend_count     FROM Friend     GROUP BY student_id ) f ON h.ID = f.student_id ORDER BY f.friend_count DESC LIMIT 1;	network_1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 3;	network_1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 3;	network_1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.friend_id JOIN Highschooler k ON f.student_id = k.ID WHERE k.name = 'Kyle' AND k.grade = 12;	network_1
SELECT h.name  FROM Friend f  JOIN Highschooler h ON f.friend_id = h.ID  WHERE f.student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle');	network_1
SELECT COUNT(friend_id) AS number_of_friends FROM Friend WHERE student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle');	network_1
SELECT COUNT(*) AS number_of_friends FROM Friend JOIN Highschooler ON Friend.friend_id = Highschooler.ID WHERE Friend.student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle');	network_1
SELECT h.ID FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id WHERE f.friend_id IS NULL;	network_1
SELECT h.ID FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id WHERE f.student_id IS NULL;	network_1
SELECT name  FROM Highschooler  WHERE grade = 12 AND ID NOT IN (SELECT student_id FROM Friend);	network_1
SELECT name  FROM Highschooler  WHERE ID NOT IN (SELECT student_id FROM Friend);	network_1
SELECT DISTINCT h.ID FROM Highschooler h JOIN Friend f ON h.ID = f.student_id JOIN Likes l ON h.ID = l.liked_id;	network_1
SELECT DISTINCT h.ID FROM Highschooler h JOIN Friend f ON h.ID = f.student_id JOIN Likes l ON h.ID = l.student_id;	network_1
SELECT DISTINCT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id JOIN Likes l ON h.ID = l.student_id	network_1
SELECT DISTINCT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id JOIN Likes l ON h.ID = l.student_id;	network_1
SELECT student_id, COUNT(*) AS like_count FROM Likes GROUP BY student_id;	network_1
SELECT student_id, COUNT(*) AS likes_count FROM Likes GROUP BY student_id;	network_1
SELECT h.name, COUNT(l.liked_id) AS number_of_likes FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.name HAVING COUNT(l.liked_id) > 0;	network_1
SELECT h.name, COUNT(l.liked_id) AS number_of_likes FROM Highschooler h JOIN Likes l ON h.ID = l.student_id WHERE h.grade = 12 GROUP BY h.name;	network_1
SELECT h.name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name ORDER BY COUNT(l.liked_id) DESC LIMIT 1;	network_1
SELECT h.name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name ORDER BY COUNT(l.liked_id) DESC LIMIT 1;	network_1
SELECT H.name FROM Highschooler H JOIN Likes L ON H.ID = L.student_id GROUP BY H.ID, H.name HAVING COUNT(L.liked_id) >= 2;	network_1
SELECT h.name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name HAVING COUNT(l.liked_id) >= 2;	network_1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id WHERE h.grade > 5 GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 2;	network_1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id WHERE h.grade > 5 GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 2;	network_1
SELECT COUNT(*) AS likes_count FROM Likes WHERE student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle');	network_1
SELECT COUNT(*) AS number_of_likes FROM Likes WHERE student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle');	network_1
SELECT AVG(h.grade) AS average_grade FROM Highschooler h WHERE h.ID IN (SELECT DISTINCT f.student_id FROM Friend f);	network_1
SELECT AVG(h.grade) AS average_grade FROM Highschooler h JOIN Friend f ON h.ID = f.student_id;	network_1
SELECT MIN(h.grade) AS minimum_grade FROM Highschooler h WHERE NOT EXISTS (     SELECT 1     FROM Friend f     WHERE f.student_id = h.ID );	network_1
SELECT MIN(grade) AS lowest_grade FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend);	network_1
SELECT DISTINCT Owners.state FROM Owners JOIN Professionals ON Owners.state = Professionals.state;	dog_kennels
SELECT DISTINCT Owners.state FROM Owners JOIN Professionals ON Owners.state = Professionals.state;	dog_kennels
SELECT AVG(CAST(age AS FLOAT)) AS average_age FROM Dogs WHERE dog_id IN (SELECT dog_id FROM Treatments);	dog_kennels
SELECT AVG(CAST(age AS FLOAT)) AS average_age FROM Dogs WHERE dog_id IN (SELECT dog_id FROM Treatments);	dog_kennels
SELECT p.professional_id, p.last_name, p.cell_number FROM Professionals p LEFT JOIN Treatments t ON p.professional_id = t.professional_id WHERE p.state = 'Indiana' OR        (SELECT COUNT(*) FROM Treatments t2 WHERE t2.professional_id = p.professional_id) > 2;	dog_kennels
SELECT p.professional_id, p.last_name, p.cell_number FROM Professionals p LEFT JOIN Treatments t ON p.professional_id = t.professional_id WHERE p.state = 'Indiana' OR (SELECT COUNT(*) FROM Treatments WHERE professional_id = p.professional_id) > 2;	dog_kennels
SELECT d.name FROM Dogs d LEFT JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY d.dog_id, d.name HAVING SUM(t.cost_of_treatment) <= 1000 OR SUM(t.cost_of_treatment) IS NULL;	dog_kennels
SELECT d.name FROM Dogs d LEFT JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY d.dog_id, d.name HAVING SUM(t.cost_of_treatment) <= 1000 OR SUM(t.cost_of_treatment) IS NULL;	dog_kennels
SELECT DISTINCT      COALESCE(o.first_name, p.first_name) AS first_name FROM      Owners o FULL OUTER JOIN      Professionals p ON o.first_name = p.first_name WHERE      (o.first_name IS NOT NULL OR p.first_name IS NOT NULL)     AND o.first_name NOT IN (SELECT name FROM Dogs)     AND p.first_name NOT IN (SELECT name FROM Dogs);	dog_kennels
SELECT DISTINCT O.first_name FROM Owners O UNION SELECT DISTINCT P.first_name FROM Professionals P WHERE P.first_name NOT IN (SELECT DISTINCT name FROM Dogs);	dog_kennels
SELECT p.professional_id, p.role_code, p.email_address FROM Professionals p LEFT JOIN Treatments t ON p.professional_id = t.professional_id WHERE t.treatment_id IS NULL;	dog_kennels
SELECT p.professional_id, p.role_code, p.email_address FROM Professionals p LEFT JOIN Treatments t ON p.professional_id = t.professional_id WHERE t.treatment_id IS NULL;	dog_kennels
SELECT o.owner_id, o.first_name, o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id GROUP BY o.owner_id, o.first_name, o.last_name ORDER BY COUNT(d.dog_id) DESC LIMIT 1;	dog_kennels
SELECT o.owner_id, o.first_name, o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id GROUP BY o.owner_id, o.first_name, o.last_name ORDER BY COUNT(d.dog_id) DESC LIMIT 1;	dog_kennels
SELECT p.professional_id, p.role_code, p.first_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.role_code, p.first_name HAVING COUNT(t.treatment_id) >= 2;	dog_kennels
SELECT p.professional_id, p.role_code, p.first_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.role_code, p.first_name HAVING COUNT(t.treatment_id) >= 2;	dog_kennels
SELECT breed_name  FROM Breeds  WHERE breed_code = (     SELECT breed_code      FROM Dogs      GROUP BY breed_code      ORDER BY COUNT(*) DESC      LIMIT 1 );	dog_kennels
SELECT breed_name FROM Breeds WHERE breed_code = (     SELECT breed_code     FROM Dogs     GROUP BY breed_code     ORDER BY COUNT(*) DESC     LIMIT 1 );	dog_kennels
SELECT o.owner_id, o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.last_name ORDER BY SUM(t.cost_of_treatment) DESC LIMIT 1;	dog_kennels
SELECT o.owner_id, o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.last_name ORDER BY SUM(t.cost_of_treatment) DESC LIMIT 1;	dog_kennels
SELECT T.treatment_type_description FROM Treatment_Types T JOIN Treatments R ON T.treatment_type_code = R.treatment_type_code GROUP BY T.treatment_type_description ORDER BY SUM(R.cost_of_treatment) ASC LIMIT 1;	dog_kennels
SELECT treatment_type_description  FROM Treatment_Types  WHERE treatment_type_code = (     SELECT treatment_type_code      FROM Treatments      ORDER BY cost_of_treatment ASC      LIMIT 1 );	dog_kennels
SELECT o.owner_id, o.zip_code FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.zip_code ORDER BY SUM(t.cost_of_treatment) DESC LIMIT 1;	dog_kennels
SELECT o.owner_id, o.zip_code FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.zip_code ORDER BY SUM(t.cost_of_treatment) DESC LIMIT 1;	dog_kennels
SELECT p.professional_id, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.cell_number HAVING COUNT(DISTINCT t.treatment_type_code) >= 2;	dog_kennels
SELECT p.professional_id, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.cell_number HAVING COUNT(DISTINCT t.treatment_type_code) >= 2;	dog_kennels
SELECT DISTINCT p.first_name, p.last_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id WHERE t.cost_of_treatment < (SELECT AVG(cost_of_treatment) FROM Treatments);	dog_kennels
SELECT DISTINCT p.first_name, p.last_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id WHERE t.cost_of_treatment < (SELECT AVG(cost_of_treatment) FROM Treatments);	dog_kennels
SELECT Treatments.date_of_treatment, Professionals.first_name FROM Treatments JOIN Professionals ON Treatments.professional_id = Professionals.professional_id;	dog_kennels
SELECT Treatments.date_of_treatment, Professionals.first_name FROM Treatments JOIN Professionals ON Treatments.professional_id = Professionals.professional_id;	dog_kennels
SELECT Charges.charge_amount AS cost, Treatment_Types.treatment_type_description FROM Charges JOIN Treatment_Types ON Charges.charge_type = Treatment_Types.treatment_type_code;	dog_kennels
SELECT Treatments.cost_of_treatment AS cost, Treatment_Types.treatment_type_description AS treatment_description FROM Treatments JOIN Treatment_Types ON Treatments.treatment_type_code = Treatment_Types.treatment_type_code;	dog_kennels
SELECT Owners.first_name, Owners.last_name, Sizes.size_description FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id JOIN Sizes ON Dogs.size_code = Sizes.size_code;	dog_kennels
SELECT Owners.first_name, Owners.last_name, Sizes.size_description FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id JOIN Sizes ON Dogs.size_code = Sizes.size_code;	dog_kennels
SELECT Owners.first_name, Dogs.name FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id;	dog_kennels
SELECT Owners.first_name, Dogs.name FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id;	dog_kennels
SELECT d.name, t.date_of_treatment FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id WHERE d.breed_code = (     SELECT breed_code     FROM Dogs     GROUP BY breed_code     ORDER BY COUNT(*) ASC     LIMIT 1 );	dog_kennels
SELECT d.name, t.date_of_treatment FROM Dogs d JOIN Breeds b ON d.breed_code = b.breed_code JOIN Treatments t ON d.dog_id = t.dog_id WHERE b.breed_name IN (     SELECT breed_name     FROM Breeds     GROUP BY breed_name     ORDER BY COUNT(*) ASC     LIMIT 1 );	dog_kennels
SELECT Owners.first_name, Dogs.name FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id WHERE Owners.state = 'Virginia';	dog_kennels
SELECT Owners.first_name, Dogs.name FROM Owners JOIN Dogs ON Owners.owner_id = Dogs.owner_id WHERE Owners.state = 'Virginia';	dog_kennels
SELECT d.date_arrived, d.date_departed FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id;	dog_kennels
SELECT d.date_arrived, d.date_departed FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id;	dog_kennels
SELECT O.last_name FROM Owners O JOIN Dogs D ON O.owner_id = D.owner_id ORDER BY D.date_of_birth DESC LIMIT 1;	dog_kennels
SELECT o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id ORDER BY d.date_of_birth DESC LIMIT 1;	dog_kennels
SELECT email_address  FROM Professionals  WHERE state IN ('Hawaii', 'Wisconsin');	dog_kennels
SELECT email_address  FROM Professionals  WHERE state IN ('Hawaii', 'Wisconsin');	dog_kennels
SELECT date_arrived, date_departed  FROM Dogs;	dog_kennels
SELECT date_arrived, date_departed  FROM Dogs;	dog_kennels
SELECT COUNT(DISTINCT dog_id) AS number_of_dogs_treated FROM Treatments;	dog_kennels
SELECT COUNT(*) AS number_of_dogs_treated FROM Treatments;	dog_kennels
SELECT COUNT(DISTINCT professional_id) AS number_of_professionals FROM Treatments;	dog_kennels
SELECT COUNT(DISTINCT professional_id) AS number_of_professionals FROM Treatments;	dog_kennels
SELECT p.role_code, p.street, p.city, p.state FROM Professionals p WHERE p.city LIKE '%West%';	dog_kennels
SELECT role_code, street, city, state  FROM Professionals  WHERE city LIKE '%West%';	dog_kennels
SELECT first_name, last_name, email_address FROM Owners WHERE state LIKE '%North%';	dog_kennels
SELECT first_name, last_name, email_address  FROM Owners  WHERE state LIKE '%North%';	dog_kennels
SELECT COUNT(*)  FROM Dogs  WHERE age < (SELECT AVG(age) FROM Dogs);	dog_kennels
SELECT COUNT(*)  FROM Dogs  WHERE age < (SELECT AVG(age) FROM Dogs);	dog_kennels
SELECT cost_of_treatment  FROM Treatments  ORDER BY date_of_treatment DESC  LIMIT 1;	dog_kennels
SELECT cost_of_treatment  FROM Treatments  ORDER BY date_of_treatment DESC  LIMIT 1;	dog_kennels
SELECT COUNT(*) AS number_of_dogs_without_treatment FROM Dogs WHERE dog_id NOT IN (SELECT dog_id FROM Treatments);	dog_kennels
SELECT COUNT(*) AS number_of_dogs_without_treatment FROM Dogs WHERE dog_id NOT IN (SELECT dog_id FROM Treatments);	dog_kennels
SELECT COUNT(*) AS owner_count FROM Owners WHERE owner_id NOT IN (SELECT DISTINCT owner_id FROM Dogs);	dog_kennels
SELECT COUNT(*) AS number_of_owners_without_dogs FROM Owners WHERE owner_id NOT IN (SELECT DISTINCT owner_id FROM Dogs);	dog_kennels
SELECT COUNT(*) AS professionals_without_treatment FROM Professionals p WHERE p.professional_id NOT IN (SELECT DISTINCT professional_id FROM Treatments);	dog_kennels
SELECT COUNT(*) AS number_of_professionals FROM Professionals WHERE professional_id NOT IN (SELECT DISTINCT professional_id FROM Treatments);	dog_kennels
SELECT name, age, weight  FROM Dogs  WHERE abandoned_yn = '1';	dog_kennels
SELECT name, age, weight  FROM Dogs  WHERE abandoned_yn = '1';	dog_kennels
SELECT AVG(CAST(age AS FLOAT)) AS average_age FROM Dogs;	dog_kennels
SELECT AVG(CAST(age AS FLOAT)) AS average_age FROM Dogs;	dog_kennels
SELECT MAX(age) AS oldest_dog_age FROM Dogs;	dog_kennels
SELECT MAX(age) AS oldest_dog_age FROM Dogs;	dog_kennels
SELECT charge_type, charge_amount  FROM Charges;	dog_kennels
SELECT charge_type, charge_amount FROM Charges;	dog_kennels
SELECT MAX(charge_amount) AS most_expensive_charge FROM Charges;	dog_kennels
SELECT charge_amount  FROM Charges  ORDER BY charge_amount DESC  LIMIT 1;	dog_kennels
SELECT email_address, cell_number, home_phone  FROM Professionals;	dog_kennels
SELECT email_address, cell_number, home_phone FROM Professionals;	dog_kennels
SELECT B.breed_name, S.size_description FROM Breeds B CROSS JOIN Sizes S;	dog_kennels
SELECT DISTINCT b.breed_name, s.size_description FROM Dogs d JOIN Breeds b ON d.breed_code = b.breed_code JOIN Sizes s ON d.size_code = s.size_code;	dog_kennels
SELECT Professionals.first_name, Treatment_Types.treatment_type_description FROM Treatments JOIN Professionals ON Treatments.professional_id = Professionals.professional_id JOIN Treatment_Types ON Treatments.treatment_type_code = Treatment_Types.treatment_type_code;	dog_kennels
SELECT Professionals.first_name, Treatment_Types.treatment_type_description FROM Treatments JOIN Professionals ON Treatments.professional_id = Professionals.professional_id JOIN Treatment_Types ON Treatments.treatment_type_code = Treatment_Types.treatment_type_code;	dog_kennels
SELECT COUNT(*) AS Total_Singers FROM singer;	singer
SELECT COUNT(*) AS Singer_Count FROM singer;	singer
SELECT Name  FROM singer  ORDER BY Net_Worth_Millions ASC;	singer
SELECT Name  FROM singer  ORDER BY Net_Worth_Millions ASC;	singer
SELECT Birth_Year, Citizenship FROM singer;	singer
SELECT Birth_Year, Citizenship FROM singer;	singer
SELECT Name  FROM singer  WHERE Citizenship <> 'France';	singer
SELECT Name  FROM singer  WHERE Citizenship <> 'French';	singer
SELECT Name  FROM singer  WHERE Birth_Year IN (1948, 1949);	singer
SELECT Name  FROM singer  WHERE Birth_Year IN (1948, 1949);	singer
SELECT Name  FROM singer  ORDER BY Net_Worth_Millions DESC  LIMIT 1;	singer
SELECT Name  FROM singer  ORDER BY Net_Worth_Millions DESC  LIMIT 1;	singer
SELECT Citizenship, COUNT(*) AS Number_of_Singers FROM singer GROUP BY Citizenship;	singer
SELECT Citizenship, COUNT(*) AS NumberOfSingers FROM singer GROUP BY Citizenship;	singer
SELECT Citizenship FROM singer GROUP BY Citizenship ORDER BY COUNT(*) DESC LIMIT 1;	singer
SELECT Citizenship FROM singer GROUP BY Citizenship ORDER BY COUNT(*) DESC LIMIT 1;	singer
SELECT Citizenship, MAX(Net_Worth_Millions) AS Max_Net_Worth FROM singer GROUP BY Citizenship;	singer
SELECT Citizenship, MAX(Net_Worth_Millions) AS Max_Net_Worth FROM singer GROUP BY Citizenship;	singer
SELECT song.Title, singer.Name FROM song JOIN singer ON song.Singer_ID = singer.Singer_ID;	singer
SELECT song.Title, singer.Name FROM song JOIN singer ON song.Singer_ID = singer.Singer_ID;	singer
SELECT DISTINCT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID WHERE so.Sales > 300000;	singer
SELECT DISTINCT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID WHERE so.Sales > 300000;	singer
SELECT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID GROUP BY s.Singer_ID, s.Name HAVING COUNT(so.Song_ID) > 1;	singer
SELECT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID GROUP BY s.Singer_ID, s.Name HAVING COUNT(so.Song_ID) > 1;	singer
SELECT s.Name, SUM(song.Sales) AS Total_Sales FROM singer s JOIN song ON s.Singer_ID = song.Singer_ID GROUP BY s.Name;	singer
SELECT s.Name, SUM so.Sales AS Total_Sales FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID GROUP BY s.Name;	singer
SELECT Name  FROM singer  WHERE Singer_ID NOT IN (SELECT Singer_ID FROM song);	singer
SELECT Name AS sname FROM singer WHERE Singer_ID NOT IN (SELECT Singer_ID FROM song);	singer
SELECT DISTINCT Citizenship FROM singer WHERE Birth_Year < 1945 OR Birth_Year > 1955;	singer
SELECT DISTINCT Citizenship FROM singer WHERE Birth_Year < 1945 OR Birth_Year > 1955 GROUP BY Citizenship HAVING COUNT(DISTINCT CASE WHEN Birth_Year < 1945 THEN Singer_ID END) > 0    AND COUNT(DISTINCT CASE WHEN Birth_Year > 1955 THEN Singer_ID END) > 0;	singer
SELECT COUNT(*) AS total_available_features FROM Other_Available_Features;	real_estate_properties
SELECT feature_type_name  FROM Ref_Feature_Types  WHERE feature_type_code = (SELECT feature_type_code                              FROM Other_Available_Features                              WHERE feature_name = 'AirCon');	real_estate_properties
SELECT rpt.property_type_description FROM Properties p JOIN Ref_Property_Types rpt ON p.property_type_code = rpt.property_type_code WHERE p.property_type_code = 'your_code_here';	real_estate_properties
SELECT property_name  FROM Properties  WHERE (property_type_code IN (SELECT property_type_code FROM Ref_Property_Types WHERE property_type_description IN ('house', 'apartment')))  AND room_count > 1;	real_estate_properties
