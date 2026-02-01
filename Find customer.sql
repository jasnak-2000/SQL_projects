--customer table

CREATE TABLE customer(
id INTEGER, 
NAME VARCHAR (10))

SELECT * FROM customer

INSERT INTO customer (id,NAME) VALUES(1,'Joe'),(2,'Henry'),(3,'Sam'),(4,'Max')

--order table

CREATE TABLE Orders(
id INTEGER, customerid INTEGER)

INSERT INTO orders (id,customerid) VALUES(2,1),(1,3) 

SELECT * FROM orders 


SELECT NAME AS customers FROM customer
LEFT JOIN orders
ON customer.id = orders.customerid WHERE orders.customerid IS NULL


