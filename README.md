# twitter-db-system
Twitter-like database system using MySQL including users, profiles, tweets, follows, likes, stored procedures, and relationships.
# Twitter Database System

A relational database system that simulates core features of a social media platform similar to Twitter using MySQL.

---

## 📌 Overview

This project models a simplified version of Twitter, including:

- User accounts and authentication
- User profiles
- Follow relationships between users
- Tweets (posts)
- Likes on tweets

The system is designed using relational database principles with proper constraints and relationships.

---

## 🧠 Database Design

The database consists of the following tables:

- Users: Stores account data (email, password, creation date)
- Profiles: Stores user profile information (username, bio)
- Follows: Represents follow relationships between users (Many-to-Many)
- Tweets: Stores user tweets
- Likes: Stores likes on tweets (Many-to-Many)

---

## 🔗 Relationships

- One-to-One: Users ↔ Profiles  
- One-to-Many: Users → Tweets  
- Many-to-Many: Users ↔ Users (Follows)  
- Many-to-Many: Users ↔ Tweets (Likes)

---

## ⚙️ Features

- Secure password storage using MD5 hashing
- Automatic ID generation using AUTO_INCREMENT
- Automatic account creation date using CURRENT_TIMESTAMP
- Fully implemented foreign key constraints
- Support for relational operations and queries

---

## 🧪 Stored Procedures

### 🔹 createAccount
Creates a new user account and profile.

Parameters:
- Email
- Password
- Username
- Bio

---

### 🔹 User_Follow
Allows a user to follow another user using usernames.

Parameters:
- Username
- Username to follow

---

## 📊 Sample Queries

### Get tweet count for a specific user

```sql
SELECT COUNT(*) AS tweet_count
FROM Tweets
WHERE user_id = 1;
