USE ShopDB
GO

CREATE TABLE Departments
(DeptID int PRIMARY KEY NOT NULL CONSTRAINT Deprt_DeptID CHECK(DeptID >= 1 and DeptID <= 10),
DeptName varchar(50) NOT NULL)

INSERT INTO Departments(DeptID, DeptName)
SELECT DISTINCT DeptID, '' FROM Goods

SELECT * FROM Departments

--7
SELECT * FROM Departments CROSS JOIN Goods

--8
SELECT * FROM Departments, Goods WHERE Departments.DeptID = Goods.DeptID

--9
SELECT * FROM Departments INNER JOIN Goods ON Departments.DeptID = Goods.DeptID

--10
INSERT INTO Departments (DeptID, DeptName) VALUES (5, 'Бакалея')

--11
SELECT * FROM Departments LEFT JOIN Goods ON Departments.DeptID = Goods.DeptID;

Select d.DeptID, d.DeptName, g.DeptID, g.GoodID, g.GName, g.Descr, g.Price, g.GCount FROM Goods g, Departments d
WHERE g.DeptID = d.DeptID
UNION
SELECT d.DeptID, d.DeptName, null as DeptID, null as GoodID, null as GName, null as Descr, null as Price, null as GCount FROM Departments d
Where not exists (SELECT NULL, NULL, * FROM Goods g where g.DeptID = d.DeptID);

--12
INSERT INTO Goods (DeptID, GName, Descr,Price, GCount) VALUES (7, 'Тетрадь', '48 листов', 80, 1000)

--13
SELECT * FROM Departments RIGHT JOIN Goods ON Departments.DeptID = Goods.DeptID

--14
SELECT * FROM Departments FULL JOIN Goods ON Departments.DeptID = Goods.DeptID

--15
SELECT DeptID, DeptName FROM Departments
EXCEPT
SELECT d.DeptID, d.DeptName FROM Departments d JOIN Goods ON d.DeptID = Goods.DeptID
UNION
SELECT DeptID, GName FROM Goods
EXCEPT
SELECT g.DeptID, g.GName FROM Goods g JOIN Departments ON g.DeptID = Departments.DeptID;

SELECT DeptID, DeptName FROM Departments d
WHERE d.DeptID NOT IN(SELECT g.DeptID FROM Goods g)
UNION 
SELECT g.DeptID, g.GName FROM Goods g WHERE g.DeptID NOT IN(SELECT d.DeptID FROM Departments d);

SELECT DeptID, DeptName FROM Departments d
WHERE not(d.DeptID = ANY(SELECT g.DeptID FROM Goods g))
UNION 
SELECT g.DeptID, g.GName FROM Goods g WHERE not(g.DeptID = ANY (SELECT d.DeptID FROM Departments d));

SELECT DeptID, DeptName FROM Departments d
WHERE Count(SELECT count(g.DeptID) FROM Goods g) > 0
UNION 
SELECT g.DeptID, g.GName FROM Goods g WHERE not(g.DeptID = ANY (SELECT d.DeptID FROM Departments d));

alter table Goods drop constraint Goods_Departments;

--16
SELECT d.DeptID, d.DeptName 
FROM Departments d
WHERE DeptID IN
	(SELECT DISTINCT DeptID FROM Goods);

SELECT d.DeptID, d.DeptName 
FROM Departments d
WHERE EXISTS
	(SELECT DISTINCT DeptID FROM Goods g WHERE d.DeptID = g.DeptID);

SELECT d.DeptID, d.DeptName
FROM Departments d
WHERE (SELECT COUNT(*) FROM Goods g WHERE g.DeptID = d.DeptID) > 0;

--17
SELECT d.DeptID, d.DeptName, SUM(g.Price * g.GCount) AS 'Стоимость проданного товара' 
FROM Departments d, Goods g
WHERE d.DeptID = g.DeptID
GROUP BY d.DeptID, d.DeptName

--18
SELECT TOP 1 d.DeptID, d.DeptName, SUM(g.Price * g.GCount) AS sales 
FROM Departments d, Goods g
WHERE d.DeptID = g.DeptID
GROUP BY d.DeptID, d.DeptName
ORDER BY sales DESC

SELECT TOP 1 d.DeptID, d.DeptName, SUM(g.Price * g.GCount) AS TotalSales FROM
Departments d
FULL JOIN Goods g ON d.DeptID = g.DeptID 
GROUP BY d.DeptID, d.DeptName
ORDER BY TotalSales DESC

--19
SELECT TOP 2 d.DeptID, d.DeptName, SUM(g.Price * g.GCount) AS sales 
FROM Departments d, Goods g
WHERE d.DeptID = g.DeptID
GROUP BY d.DeptID, d.DeptName
ORDER BY sales DESC

SELECT TOP 2 d.DeptID, d.DeptName, SUM(g.Price * g.GCount) AS TotalSales FROM
Departments d
FULL JOIN Goods g ON d.DeptID = g.DeptID 
GROUP BY d.DeptID, d.DeptName
ORDER BY TotalSales DESC

--20
SELECT GoodID, GName, (Price * GCount) * 100.0 / SUM(GCount * Price) OVER (PARTITION BY DeptID) AS Percentage FROM Goods--21UPDATE Goods SET Price += (SELECT AVG(Price) * 0.1 FROM Goods)--22CREATE TABLE Discount
(DiscountId int IDENTITY PRIMARY KEY NOT NULL,
DeptID int NOT NULL CONSTRAINT CheckFromGoods_DeptID CHECK (DeptID >= 1 and DeptID <= 10),
GoodId int NOT NULL,
GName varchar(20) NOT NULL,
Descr varchar(50) NULL,
Price smallmoney NOT NULL CONSTRAINT CheckFromGoods_Price CHECK (Price > 0),
GCount int NOT NULL CONSTRAINT CheckFromGoods_GCount CHECK (GCount > 0),
Discount smallmoney)INSERT INTO Discount (DeptID, GoodID, GName, Descr, Price, GCount, Discount)
SELECT DeptID, GoodID, GName, Descr, Price, GCount,
CASE
	WHEN Price < 10 
	THEN Price * 0.2

	WHEN Price BETWEEN 10 AND 50 
	THEN Price * 0.1

	ELSE Price * 0.05
END
FROM Goods;--23ALTER TABLE Goods
ADD CONSTRAINT Goods_Departments
FOREIGN KEY (DeptID) REFERENCES Departments(DeptID);

DELETE FROM Goods WHERE DeptID NOT IN (SELECT DeptID FROM Departments);

SELECT * FROM fn_dblog(NULL, NULL)