CREATE TABLE Trips(
id INTEGER,client_id INTEGER,driver_id INTEGER,city_id INTEGER,status VARCHAR(30),request_at date);

INSERT INTO Trips (id,client_id,driver_id,city_id,status,request_at) VALUES(1,1,10,1,'completed','2023-07-12'),(2,2,11,1,'cancelled_by_driver',	'2023-07-12'),(3,3,12,6,'completed','2023-07-12'),(4,4,13,6,'cancelled_by_client','2023-07-12'),(5,1,10,1,'completed','2023-07-13'),(6,2,11,6,	'completed','2023-07-13'),(7,3,12,6,'completed','2023-07-13'),(8,2,12,12,'completed','2023-07-14'),(9,3,10,12,'completed','2023-07-14'),(10,4,13,12,'cancelled_by_driver','2023-07-14');

CREATE TABLE Users(
users_id INTEGER,banned VARCHAR(10),ROLE VARCHAR(10));

INSERT INTO Users (users_id,banned,ROLE) VALUES (1,'No','client'),(2,'Yes','client'),(3,'No','client'),(4,'No','client'),(10,'No','driver'),(11,'No','driver'),(12,'No','driver'),(13,'No','driver');


SELECT * FROM Trips
SELECT * FROM Users

SELECT * FROM  trips
INNER JOIN Users
ON client_id = users_id

SELECT * FROM trips
INNER JOIN Users  
ON driver_id = users_id

SELECT *
FROM trips t
JOIN users c ON t.client_id = c.users_id;

 
SELECT *
FROM trips t
JOIN users c ON t.client_id = c.users_id
JOIN users d ON t.driver_id = d.users_id
WHERE c.banned = 'No'
  AND d.banned = 'No';
  
 -- cancellation trips


SELECT request_at AS DAY, round(sum(CASE WHEN status IN ('cancelled_by_client', 'cancelled_by_driver') THEN 1 ELSE 0 END )::NUMERIC/count(*), 2) AS cancellation_rate FROM trips t
INNER JOIN users c 
    ON t.client_id = c.users_id
INNER JOIN users d 
    ON t.driver_id = d.users_id
WHERE c.banned = 'No'
  AND d.banned = 'No'
GROUP BY t.request_at
ORDER BY t.request_at; 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
