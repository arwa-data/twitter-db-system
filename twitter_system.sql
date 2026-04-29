-- إنشاء قاعدة البيانات
CREATE DATABASE TwitterDB;
USE TwitterDB;

--------------------------------------------------
-- Users
--------------------------------------------------
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    password BINARY(64),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--------------------------------------------------
-- Profiles
--------------------------------------------------
CREATE TABLE Profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    username VARCHAR(50) UNIQUE,
    bio TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

--------------------------------------------------
-- Follows (Many to Many)
--------------------------------------------------
CREATE TABLE Follows (
    follower_id INT,
    following_id INT,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES Users(user_id),
    FOREIGN KEY (following_id) REFERENCES Users(user_id)
);

--------------------------------------------------
-- Tweets
--------------------------------------------------
CREATE TABLE Tweets (
    tweet_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

--------------------------------------------------
-- Likes
--------------------------------------------------
CREATE TABLE Likes (
    user_id INT,
    tweet_id INT,
    PRIMARY KEY (user_id, tweet_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (tweet_id) REFERENCES Tweets(tweet_id)
);

--------------------------------------------------
-- Procedure: createAccount
--------------------------------------------------
DELIMITER //

CREATE PROCEDURE createAccount(
    IN p_email VARCHAR(100),
    IN p_password VARCHAR(100),
    IN p_username VARCHAR(50),
    IN p_bio TEXT
)
BEGIN
    INSERT INTO Users (email, password)
    VALUES (p_email, MD5(p_password));

    SET @last_id = LAST_INSERT_ID();

    INSERT INTO Profiles (user_id, username, bio)
    VALUES (@last_id, p_username, p_bio);
END //

DELIMITER ;

--------------------------------------------------
-- Procedure: User_Follow
--------------------------------------------------
DELIMITER //

CREATE PROCEDURE User_Follow(
    IN user_name VARCHAR(50),
    IN follow_name VARCHAR(50)
)
BEGIN
    DECLARE u1 INT;
    DECLARE u2 INT;

    SELECT user_id INTO u1 FROM Profiles WHERE username = user_name;
    SELECT user_id INTO u2 FROM Profiles WHERE username = follow_name;

    INSERT INTO Follows (follower_id, following_id)
    VALUES (u1, u2);
END //

DELIMITER ;


-- إدخال بيانات


CALL createAccount('a@gmail.com', '123456', 'arwa', 'CS student');
CALL createAccount('b@gmail.com', '123456', 'sara', 'Designer');

CALL User_Follow('arwa', 'sara');

INSERT INTO Tweets (user_id, content)
VALUES (1, 'Hello World'),
       (1, 'Second tweet'),
       (2, 'Hi!');

--------------------------------------------------
-- عدد التغريدات لمستخدم
--------------------------------------------------

SELECT COUNT(*) AS tweet_count
FROM Tweets
WHERE user_id = 1;