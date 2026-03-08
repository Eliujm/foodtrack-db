CREATE DATABASE school;
USE school;

CREATE TABLE teachers (
teacher_id INT PRIMARY KEY,
names VARCHAR(100),
address NVARCHAR(100));

CREATE TABLE ClassRoom(
room_id INT PRIMARY KEY,
size INT,
location VARCHAR(100));

ALTER TABLE ClassRoom 
ADD teacher_id INT
FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id);

CREATE TABLE Restroon(
location INT,
User_id INT,
CONSTRAINT FK_user_teacher FOREIGN KEY(User_id) REFERENCES teachers(teacher_id))


CREATE TABLE Students (
student_id VARCHAR(100) PRIMARY KEY,
names VARCHAR(100),
room_id INT,
teacher_id INT,
FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id),
FOREIGN KEY (room_id) REFERENCES ClassRoom(room_id));

SELECT * FROM teachers
ALTER TABLE Students 
ADD address VARCHAR(100);

INSERT INTO teachers(teacher_id,names,address)
VALUES (104,'carter', '24 st '),
(103,'gartier','6th ave'),
(105,'buchannan','main street')


SELECT * FROM sys.foreign_keys

CREATE TABLE df(
alias NVARCHAR(100),
title VARCHAR(100),
id VARCHAR(100));

BULK INSERT df
FROM 'C:\henrylocal\Module_1\Notebook\new_df.csv'
WITH(
    FIRSTROW = 2,
    FIELDTERMINATOR =',',
    ROWTERMINATOR ='\n');


SELECT * FROM df


