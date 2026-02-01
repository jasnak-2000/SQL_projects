CREATE TABLE products(
productid INTEGER, productname VARCHAR(20),price DECIMAL(10,2))

INSERT INTO products (productid,productname,price) VALUES (1,'Apple',2.50),(2,'Banana',1.50),(3,'Orange',3.00),(4,'Mango',2.00)


SELECT * FROM products

CREATE TABLE orders(
orderid INTEGER, 
productid INTEGER,
quantity INTEGER,
sales DECIMAL(10,2))

INSERT INTO orders (orderid,productid,quantity,sales) VALUES (1,1,10,25.00),(2,1,5,12.50),(3,2,8,12.00),(4,3,12,36.00),(5,4,6,12.00)

SELECT * FROM orders

-- join

SELECT * FROM products
NATURAL JOIN orders

CREATE TABLE purchase_2 AS
SELECT * FROM products
NATURAL JOIN orders

SELECT * FROM purchase_2

CREATE TABLE purchase_4 AS 
SELECT *,(quantity*price) AS revenue FROM purchase_2

SELECT productname,to_char(sum(revenue),'FM999990.00')AS totalrevenue FROM purchase_4 GROUP BY productname ORDER BY totalrevenue DESC