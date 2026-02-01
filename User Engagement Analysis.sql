CREATE TABLE Posts(
post_id INTEGER,post_content VARCHAR(50),post_date TIMESTAMP);

INSERT INTO Posts(post_id,post_content,post_date) VALUES (1,'Lorem ipsum dolor sit amet','2023-08-25 10:00:00'),(2,'Exploring the beauty of nature','2023-08-26 15:30:00'),(3,'Unveiling the latest tech trends','2023-08-27 12:00:00'),(4,'Journey into the world of literature','2023-08-28 09:45:00'),(5,'Capturing the essence of city life','2023-08-29 16:20:00');

SELECT * FROM Posts;

CREATE TABLE UserReactions(
reaction_id INTEGER,user_id INTEGER,post_id INTEGER,reaction_type VARCHAR(15),reaction_date TIMESTAMP);

INSERT INTO UserReactions(reaction_id,user_id,post_id,reaction_type,reaction_date) VALUES (1,101,1,'like','2023-08-25 10:15:00'),(2,102,1,	'comment','2023-08-25 11:30:00'),(3,103,1,'share','2023-08-26 12:45:00'),(4,101,2,'like','2023-08-26 15:45:00'),(5,102,2,'comment','2023-08-27 09:20:00'),(6,104,2,'like','2023-08-27 10:00:00'),(7,105,3,'comment','2023-08-27 14:30:00'),(8,101,3,'like','2023-08-28 08:15:00'),(9,103,4,	'like','2023-08-28 10:30:00'),(10,105,4,'share','2023-08-29 11:15:00'),(11,104,5,'like','2023-08-29 16:30:00'),(12,101,5,'comment','2023-08-30 09:45:00'); 

SELECT * FROM UserReactions

SELECT p.post_id,p.post_content, 
sum(CASE WHEN ur.reaction_type = 'like' THEN 1 ELSE 0 END ) AS numl_likes, 
sum (CASE WHEN ur.reaction_type ='comment' THEN 1 ELSE 0 END) AS num_commetns,
sum(CASE WHEN ur.reaction_type = 'share' THEN 1 ELSE 0 END) AS num_shares FROM Posts P
JOIN UserReactions ur
    ON p.post_id =  ur.post_id 
WHERE P.post_id = 2 
GROUP BY P.Post_id, P.post_content;

