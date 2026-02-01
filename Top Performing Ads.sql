CREATE TABLE Ad_performance(
adid INTEGER,VIEWS INTEGER,clicks INTEGER,COST DECIMAL(10,2))

INSERT INTO Ad_performance (adid,VIEWS,clicks,COST) VALUES (1,1000,50,20.5),(2,800,30,15.2),(3,1200,80,25.7),(4,600,20,10.9),(5,1500,120,40.3)

SELECT * FROM Ad_performance

SELECT adid,to_char( round((clicks*100.0/VIEWS),2),'FM999.00') AS CTR ,VIEWS,clicks,COST FROM Ad_performance ORDER BY CTR DESC