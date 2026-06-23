CREATE DATABASE Cape_Coder;
USE Cape_Coder;
CREATE TABLE INVENTORY(
WarehouseId INT,
SKU INT,
SKU_Description VARCHAR(100),
QuantityOnHand INT,
QuantityOnOrder INT);
 INSERT INTO INVENTORY VALUES(100, 100100, "Std.Scuba Tank, Yellow", 250, 0),
 (200, 100100, "Std.Scuba Tank, Yellow", 100, 50),
 (300, 100100, "Std.Scuba Tank, Yellow", 100, 0),
 (400, 100100, "Std.Scuba Tank, Yellow", 200, 0),
 (100, 100200, "Std.Scuba Tank, Magenta", 200, 30),
 (200, 100200, "Std.Scuba Tank, Magenta", 75, 75),
 (300, 100200, "Std.Scuba Tank, Magenta", 100, 100),
 (400, 100200, "Std.Scuba Tank, Magenta", 250, 0),
 (100, 101100, "Std.Scuba Tank, Clear", 0, 500),
 (200, 101100, "Std.Scuba Tank, Clear", 0, 500),
 (300, 101100, "Std.Scuba Tank, Clear", 300, 200),
 (400, 101100, "Std.Scuba Tank, Clear", 450, 0);
 SELECT SKU, SKU_Description FROM INVENTORY;
 SELECT SKU_Description, SKU FROM INVENTORY;
 SELECT WarehouseId FROM INVENTORY;
 SELECT * FROM INVENTORY;
 SELECT * FROM INVENTORY WHERE QuantityOnHand > 0;
  SELECT SKU, SKU_Description FROM INVENTORY WHERE QuantityOnHand = 0;
   SELECT SKU, SKU_Description, WarehouseID FROM INVENTORY WHERE QuantityOnHand = 0 ORDER BY WarehouseID ASC;
   SELECT SKU, SKU_Description, WarehouseID FROM INVENTORY WHERE QuantityOnHand > 0 ORDER BY WarehouseID DESC, SKU ASC;
   SELECT SKU, SKU_Description, WarehouseID FROM INVENTORY WHERE QuantityOnHand = 0 AND QuantityOnHand > 0 ORDER BY WarehouseID DESC, SKU ASC;
   SELECT SKU, SKU_Description, WarehouseID FROM INVENTORY WHERE QuantityOnHand = 0 AND QuantityOnHand = 0 ORDER BY WarehouseID DESC, SKU ASC;
SELECT SKU, SKU_DESCRIPTION, WarehouseID, QuantityOnHand FROM INVENTORY WHERE QuantityOnHand > 1 AND QuantityOnHand BETWEEN 2 AND 9;          
SELECT SKU, SKU_DESCRIPTION FROM INVENTORY WHERE  SKU_Description LIKE "Half-Dome%"; 
SELECT SKU, SKU_DESCRIPTION FROM INVENTORY WHERE  SKU_Description LIKE "Climb%"; 
SELECT SKU, SKU_DESCRIPTION FROM INVENTORY WHERE  SKU_Description LIKE "__d%"; 

SELECT SUM(QuantityOnHand) AS TotalQuantityOnHand,
       AVG(QuantityOnHand) AS AverageQuantityOnHand,
       MIN(QuantityOnHand) AS MinimumQuantityOnHand,
       MAX(QuantityOnHand) AS MaximimQuantityOnHand,
       COUNT(QuantityOnHand) AS RowCountQuantityOnHand
FROM IINVENTORY;

SELECT WareHouseID, SUM(QuantityOnHand) AS TotalItemsOnHand 
FROM INVENTORY GROUP BY WareHouseID ORDER BY TotalItemsOnHand DESC;
SELECT WareHouseID, SUM(QuantityOnHand) AS TotalItemsOnHand 
FROM INVENTORY WHERE QuantityOnHand < 3  GROUP BY WarehouseID ORDER BY TotalItemsOnHandT3 DESC;
SELECT WarehouseID, SUM(QuanttyOnHand) AS TotalItemOnHandLT3 FROM INVENTORY
WHERE QUATITYOnHand < 3 GROUP BY WarehouseID HAVING COUNT(*) < 2 ORDER BY TotalItemsOnHandLT3 DESC;

USE Cape_Coder;
CREATE TABLE WAREHOUSE(
WarehouseID INT,
WarehouseCity CHARACTER(30),
WarehouseState CHARACTER(2),
Manager CHARACTER(35),
SquareFeet INT);
INSERT INTO WAREHOUSE VALUES(100, "Atlanta", "GA", "Dave Jones", 125000),
(200, "Chicago", "IL", "Lucille Smith", 100000),
(300, "Bangor", "ME", "Bart Evans", 150000),
(400, "Seattle", "WA", "Dele Rogers", 130000),
(500, "San Francisco", "CA", "Grace Jefferson", 120000);
SELECT I.SKU, I.SKU_Description, W.WarehouseID, W.WarehouseCity
FROM INVENTORY AS I JOIN WAREHOUSE AS W 
ON I.WarehouseID = W.WarehouseID
WHERE W.WarehouseCity = "Atlanta"
OR W.WarehouseCity = "Bangor" 
OR W.WarehouseCity = "Chicago";

SELECT I.SKU, I.SKU_Description, I.WarehouseID, W.WarehouseCity AND W.WarehouseState
FROM INVENTORY AS I JOIN WAREHOUSE AS W ON I.WarehouseID = W.WarehouseID
WHERE W.WarehouseCity IN ('Atlanta', 'BONGOR', 'Chicago');

SELECT I.SKU, I.SKU_Description, W.WarehouseID, W.WarehouseCity, W.WarehouseState
FROM INVENTORY AS I JOIN WAREHOUSE AS W
ON I.WarehouseID = W.WarehouseID
WHERE W.Manager = 'Lucille Smith';

-- USES SUBQUERY
SELECT SKU, SKU_Description, WarehouseID
FROM INVENTORY
WHERE WarehouseID IN(
SELECT WarehouseID
FROM WAREHOUSE
WHERE Manager = "Lucille Smith"
);

-- USES JOIN
SELECT SKU, SKU_Description, WarehouseID
FROM INVENTORY AS I JOIN WAREHOUSE AS W ON
I.WarehouseID = W.WarehouseID
WHERE Manager = "Lucille Smith";

-- 2.46
SELECT WarehouseID, WarehouseCity, Manager
FROM WAREHOUSE
WHERE WarehouseID IN(
SELECT WarehouseID
FROM INVENTORY 
 WHERE SKU = 101100);

-- 2.47
SELECT W.WrehouseId, W.WarehouseCity, W.WarehouseState, W.Manager
FROM WAREHOUSE AS W JOIN INVENTORY AS I 
ON W.WarehouseID = I.WarehouseID
WHERE I.SKU = 101100; 

-- 2.48 uses a subquery
SELECT SKU, SKU_Description, WarehouseID
FROM INVENTORY
WHERE WarehouseID IN (
SELECT WarehouseID
FROM WAREHOUSE
WHERE SquareFootage < 100000
);

-- 2.49 use a join
SELECT I.SKU, I.SKU_Description, W.WarehouseID, W.WrehouseCity, W.WarehouseState
FROM INVENTORY AS I JOIN WAREHOUSE AS W ON I.WrehouseID = W.WarehouseID
WHERE W.SquareFootage < 100000;

-- 2.50
SELECT WarehouseID, WarehouseCity, WarehouseState
FROM WAREHOUSE
WHERE SquareFootage > (
SELECT AVG(SquareFootage)
FROM WAREGOUSE
);

-- 2.51 error
SELECT WarehouseID, WarehouseCity, WarehouseState,
(SELECT AVG(SquareFootage) FROM WAREHOUSE) 
AS AverageSquareFootage FROM WAREHOUSE
WHERE SquareFootage > (
SELECT AVG(SquareFootage)
FROM WAREHOUSE
);

-- 2.52
SELECT WarehouseID, WarehouseCity, WarehouseState,
(SquareFootage - (SELECT AVG(SquareFootage) FROM WAREHOUSE))
AS WarehouseSquareFootageVariance
FROM WAREHOUSE
WHERE SquareFootage > (
SELECT AVG(SquareFootage)
FROM WAREHOUSE
);

-- 2.53
SELECT W.WarehouseID, W.WarehouseCity, W.WarehouseState, I.SKU, I.QuantityOnHand
FROM WAREHOUSE AS W LEFT OUTER JOIN INVENTORY AS I
ON W.WarehouseID = I.WarehouseID;

-- 2.54
SELECT W.WarehouseID, W.WarehouseCity, W.WarehouseState, I.SKU, I.QuantityOnHand
FROM WAREHOUSE AS W RIGHT OUTER JOIN INVENTORY 
AS I ON W.WarehouseID = I.WarehouseID;

-- 2.55 ERROR FULL
SELECT W.WarehouseID, W.WarehouseCity, W.WarehouseState, I.SKU, I.QuantityOnHand
FROM WAREHOUSE AS W FULL OUTER JOIN INVENTORY
 AS I ON W.WarehouseID = I.WarehouseID;