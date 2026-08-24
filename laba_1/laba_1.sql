USE master
GO

CREATE DATABASE MyDB
ON
(NAME = MyDB,
 FILENAME = 'C:\ssms_databases\MyDB.mdf' ,
 SIZE = 4 ,
 MAXSIZE = 10,
 FILEGROWTH = 1)
LOG ON
(NAME = MyDB_log ,
 FILENAME = 'C:\ssms_databases\MyDB.ldf' ,
 SIZE = 2 ,
 MAXSIZE = 5 ,
 FILEGROWTH = 1)

EXEC sp_helpdb MyDB
GO

ALTER DATABASE MyDB MODIFY FILE ( NAME = 'MyDB', MAXSIZE = 15360KB )
GO

CREATE DATABASE MyDB

USE MyDB
GO

CREATE TABLE table1
(id int NOT NULL,
fio varchar(20) NULL,
datar datetime)INSERT INTO table1 (id, fio, datar)
VALUES (1, 'Shohov Andrey', '2003-05-10T07:00:00'),(2, 'Ivanov Ivan', '2000-10-11T02:00:00')--SELECTSELECT * FROM table1ALTER DATABASE MyDB ADD FILEGROUP newFileGroupALTER DATABASE MyDB ADD FILE (NAME = NewDb_dat,
 FILENAME = 'C:\ssms_databases\NewDb_dat.mdf' ,
 SIZE = 4 ,
 MAXSIZE = 10 ,
 FILEGROWTH = 1) TO FILEGROUP newFileGroup

 ALTER DATABASE MyDB MODIFY FILEGROUP newFileGroup DEFAULT

 CREATE DATABASE MyDB_snapshot ON 
 (NAME = NewDb_dat, FILENAME = 'C:\ssms_databases\NewDb_snap.ss'),
 (NAME = MyDB, FILENAME = 'C:\ssms_databases\MyDB_snap.ss')
 AS SNAPSHOT OF MyDB

 USE MyDB_snapshot
 GO

SELECT * FROM table1
 where id = 1

 UPDATE table1 SET fio = 'Stepanov Aleksey' WHERE id = 1