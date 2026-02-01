CREATE TABLE Emails(
id INTEGER,	NAME VARCHAR(10),email VARCHAR(30),phone BIGINT);

SELECT * FROM Emails

INSERT INTO Emails (id,NAME,email,phone) VALUES(1,'Rahul','rahul@exmple.com',9839473902),(2,'Rohit','rohit@example.com',9883782971),(3,'Suresh','rahul@exmple.com',7654321098),(4,'Manish','manish@example.com',8927394619),(5,'Amit','amit@example.com',9399303840),(6,'Rahul','rahul@exmple.com',9737466147);


SELECT * FROM (SELECT DISTINCT ON (email)* FROM emails ORDER BY email,id ASC) ORDER BY id ASC
