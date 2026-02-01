CREATE TABLE purchase(
customerid INTEGER, productid VARCHAR(5),purchasedate date, quantity INTEGER, revenue DECIMAL(5,2))

INSERT INTO purchase (customerid ,productid, purchasedate,quantity,revenue) VALUES (1,'A','2023-01-01',5,100.00),(2,'B','2023-01-02',3,50.00),(3,'A','2023-01-03',2,30.00),(4,'C','2023-01-03',1,20.00),(1,'B','2023-01-04',4,80.00)

SELECT * FROM purchase

--calculations:

--1) total revenue:

SELECT to_char(sum(revenue),'FM999.00') AS total_revenue FROM purchase 

--2)total sales by product 

SELECT productid,sum(quantity) AS totalquantity,to_char(sum(revenue),'FM999.00') AS totalrevenue FROM purchase GROUP BY productid ORDER BY productid ASC

--3)top customer by Revenue

SELECT customerid, sum(revenue) AS totalrevenue FROM purchase GROUP BY customerid ORDER BY customerid ASC