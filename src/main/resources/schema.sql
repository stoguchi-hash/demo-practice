-- 各種テーブル削除
DROP TABLE IF EXISTS guests;
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS users;

-- guests テーブルを作成するクエリ
CREATE TABLE guests (
id SERIAL PRIMARY KEY,
name VARCHAR(20),
email VARCHAR(255),
password VARCHAR(10)
);

-- reports テーブルを作成するクエリ
CREATE TABLE reports (
id SERIAL PRIMARY KEY,
users_id INTEGER,
title VARCHAR(50),
date DATE,
contents TEXT
);

-- reviews テーブルを作成するクエリ
CREATE TABLE reviews (
id SERIAL PRIMARY KEY,
reports_id INTEGER,
name VARCHAR(20),
contents TEXT
);

-- users テーブルを作成するクエリ
CREATE TABLE users (
id SERIAL PRIMARY KEY,
name VARCHAR(20),
email VARCHAR(255),
password VARCHAR(10)
);