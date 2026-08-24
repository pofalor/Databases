CREATE DATABASE ShopDB
GO

USE ShopDB
GOCREATE TABLE Goods
(DeptID int default 1 NOT NULL 
CONSTRAINT Goods_DeptID CHECK (DeptID >= 1 and DeptID <= 10),
GoodID int IDENTITY (10,10) PRIMARY KEY NOT NULL,
GName varchar(20) NOT NULL,
Descr varchar(50) NULL,
CONSTRAINT Unique_Name_And_Descr UNIQUE (GName, Descr),
Price smallmoney NOT NULL CONSTRAINT Goods_Price CHECK (Price >0),
GCount int NOT NULL CONSTRAINT Goods_GCount CHECK (GCount > 0))

--5
INSERT INTO Goods (DeptID, GName, Descr,Price, GCount)
VALUES
(1, 'ручка', 'шариковая', 2, 100),
(1, 'ручка', 'гелевая', 10, 50),
(1, 'карандаш', 'простой', 5, 200),
(1, 'карандаш', 'механический', 10, 30),
(2, 'мыло', 'хозяйственное', 6, 200),
(2, 'мыло', 'детское', 7, 150),
(2, 'шампунь', '"Чистая линия"', 50,7)INSERT INTO Goods (DeptID, GName, Descr, Price, GCount)
VALUES (3, 'хлеб', 'сельский', 20, 30), 
(DEFAULT, 'ручка', NULL, 15, 40)

DELETE FROM Goods
WHERE Descr is NULL

UPDATE Goods
SET Price += (Price * 0.1)SELECT * FROM Goods

SELECT * FROM Goods WHERE DeptID = 1SELECT * FROM Goods WHERE Price BETWEEN 10 and 30--12SELECT * FROM Goods WHERE DeptID IN (1,3)SELECT * FROM Goods WHERE GName LIKE 'р%'INSERT INTO Goods (DeptID, GName, Price, GCount)
VALUES (4, 'Супер_суп', 200, 20)SELECT * FROM Goods WHERE GName LIKE '%[_]%'SELECT GName FROM GoodsSELECT DISTINCT GName FROM Goodsselect GName FROM Goods GROUP BY GName SELECT *, Price * GCount AS Cost FROM GoodsSELECT MIN(Price) AS Minimun, AVG(Price) AS Average, MAX(Price) AS Maximun FROM GoodsSELECT COUNT(*) AS LotGood FROM Goods WHERE DeptID = 1--20SELECT COUNT(*) AS 'Count goods with description' FROM GoodsSELECT SUM(Price * GCount) AS 'Sum goods from 2 dept' FROM Goods WHERE DeptID = 2SELECT * FROM Goods ORDER BY GNameSELECT * FROM Goods ORDER BY DeptID, Price DESCSELECT DeptID, SUM(GCount * Price) AS 'Стоимость товаров' FROM Goods GROUP BY DeptIDSELECT AVG(Price) AS 'Средняя цена' FROM Goods WHERE Price > 9 --26SELECT GName, MAX(Price) AS 'Максимальная цена' FROM Goods GROUP BY GName--27SELECT DeptID FROM Goods GROUP BY DeptID HAVING COUNT(*) > 2--написать запрос, который выводит среднее значение по GNameSelect Gname, AVG(Price) FROM Goods Group by GName