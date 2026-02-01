CREATE TABLE SALES(
ProductId INTEGER ,
ProductName VARCHAR(10),SellingPrice DECIMAL(10,2));


SELECT * FROM SALES

INSERT INTO SALES(ProductId,ProductName,SellingPrice) VALUES(1,'productA',100.00),(2,'productB',150.00),(1,'productA',120.00),(3,'productC',200.00),(2,'productB',180.00),(1,'productA',90.00),(3,'productC',210.00)

SELECT * FROM SALES

SELECT ProductName , TO_CHAR(avg(SellingPrice),'FM999.000000') FROM  SALES  GROUP BY ProductName ORDER BY ProductName ASC

