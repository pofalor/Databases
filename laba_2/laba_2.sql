CREATE DATABASE BookShopDB
GOEXEC sp_helpdb BookShopDBUSE BookShopDB
GO

CREATE TABLE Authors
(AuthorID int NOT NULL IDENTITY(100, 1) PRIMARY KEY,
FirstName varchar(30) NOT NULL default 'unknown',
LastName varchar(30) NULL,
YearBorn char(4) NULL,
YearDied char(4) NOT NULL default 'no')

EXEC sp_help Authors

ALTER TABLE Authors
ADD Descr varchar(200) NOT NULL

CREATE TABLE Books
(BookID int NOT NULL IDENTITY PRIMARY KEY,
Title varchar(100) NOT NULL,
Genre varchar(50) NULL)

CREATE TABLE BookAuthor
(BookID int NOT NULL,
AuthorID int NOT NULL)

ALTER TABLE BookAuthor
ADD PRIMARY KEY (BookID, AuthorID)

ALTER TABLE BookAuthor
ADD CONSTRAINT BookAuthor_Books
FOREIGN KEY (BookID) REFERENCES Books(BookID)

ALTER TABLE BookAuthor
ADD CONSTRAINT BookAuthor_Authors
FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)

ALTER TABLE Authors
ADD CONSTRAINT Authors_YearBorn
CHECK (YearBorn LIKE '[1-2][0,6-9][0-9][0-9]'
AND GETDATE() > YearBorn)

ALTER TABLE Authors
ADD CONSTRAINT Authors_YearDied
CHECK ((YearDied LIKE '[1-2][0,6-9][0-9][0-9]' OR YearDied LIKE 'no') AND GETDATE() > YearDied)INSERT INTO Authors (FirstName, LastName, YearBorn, YearDied, Descr)
VALUES ('Андрей', 'Иванов', '2024', 'no', 'Тест'),('Александр', 'Петров', '2025', 'no', 'Тест 2'),('Дмитрий', 'Ивн', '2026', 'no', 'Самобытный уральский писатель')SELECT * FROM fn_dblog(NULL,NULL)
ALTER TABLE Authors
ADD CONSTRAINT Authors_YearDied_and_Born
CHECK (YearDied > YearBorn)

INSERT INTO Authors (FirstName, LastName, YearBorn, YearDied, Descr)
VALUES ('Алексей', 'Иванов', '1969', 'no', 'Самобытный уральский писатель')

INSERT INTO Authors (FirstName, LastName, YearBorn, YearDied, Descr)
VALUES ('Джорж', 'Оруэлл', '1903', '1950', 'Британский писатель, журналист и литературный критик, радиоведущий, автор мемуаров, публицист.')

INSERT INTO Authors (FirstName, LastName, YearBorn, Descr)
VALUES ('Ivan', 'Ivanov', '2000', 'Американский автор детских рассказов')

SELECT * FROM Authors

INSERT INTO Books (Title, Genre)
VALUES
('Сердце Пармы', 'Ирония'),
('Географ глобус пропил', 'Стихотворение'),
('Ненастье', 'Стихотворение'),
('Тобол', 'Повесть'),
('New poem', 'Стихотворение'),
('New story', 'Рассказ'),
('New novel', 'Роман'),
('1984', 'Роман'),
('Скотный двор', 'Повесть'),
('Почему я пишу', 'Эссе'),
('Дни в Бирме', 'Роман');

SELECT * FROM Books

INSERT INTO BookAuthor (BookID, AuthorID)
--Так получилось(айдишники: 1,3,5) из-за того, что пытался вставить неверные данные
VALUES (1,1), (2,1), (3,1), (4,1), (5,3), (6,3), (7,3), (8,5), (9,5), (10,5), (11,5)

SELECT a.FirstName, a.LastName 
FROM Books b, Authors a, BookAuthor ba
WHERE ba.AuthorID = a.AuthorID
AND ba.BookID = b.BookID
AND b.Title = 'Скотный двор';