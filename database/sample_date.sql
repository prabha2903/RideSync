USE RideSyncDB;

INSERT INTO Vehicle (PlateNumber, Model) VALUES
('B-101-RSA','Dacia Logan'),('B-102-RSB','Toyota Corolla'),('B-103-RSC','Skoda Octavia'),
('B-104-RSD','Hyundai i30'),('B-105-RSE','Renault Megane'),('B-106-RSF','VW Passat'),
('B-107-RSG','Ford Focus'),('B-108-RSH','Kia Ceed'),('B-109-RSI','Tesla Model 3'),
('B-110-RSJ','Toyota Prius');

INSERT INTO Rider (FirstName, LastName, Phone) VALUES
('Asha','Rao','9000000001'),('Ben','Carter','9000000002'),('Carla','Diaz','9000000003'),
('Dev','Mehta','9000000004'),('Elena','Popa','9000000005'),('Farid','Khan','9000000006'),
('Grace','Lee','9000000007'),('Hari','Nair','9000000008'),('Ioana','Stan','9000000009'),
('Jon','Smith','9000000010');

INSERT INTO Driver (FirstName, LastName, VehicleID, Status) VALUES
('Ravi','Kumar',1,'Online'),('Mihai','Ionescu',2,'Online'),('Sara','Ali',3,'OnTrip'),
('Tom','Brown',4,'Offline'),('Uma','Iyer',5,'Online'),('Victor','Marin',6,'Online'),
('Wei','Chen',7,'Offline'),('Xavier','Lopez',8,'Online'),('Yara','Haddad',9,'Online'),
('Zane','Miller',10,'Offline');

INSERT INTO Trip (RiderID, DriverID, RequestedAt, MatchedAt, Status, Fare) VALUES
(1,1,'2026-12-20 08:00:00','2026-12-20 08:00:02','Completed',150.00),
(2,2,'2026-12-20 09:00:00','2026-12-20 09:00:01','Completed',220.50),
(3,4,'2026-12-20 10:00:00','2026-12-20 10:00:02','Completed',95.00),
(4,5,'2026-12-20 11:00:00','2026-12-20 11:00:01','Completed',310.00),
(5,6,'2026-12-21 08:30:00','2026-12-21 08:30:02','Completed',180.75),
(6,7,'2026-12-21 12:00:00','2026-12-21 12:00:01','Completed',130.00),
(7,8,'2026-12-21 18:00:00','2026-12-21 18:00:02','Completed',260.00),
(8,9,'2026-12-22 07:45:00','2026-12-22 07:45:01','Completed',175.25),
(9,10,'2026-12-22 14:00:00','2026-12-22 14:00:02','Completed',205.00),
(10,1,'2026-12-22 20:00:00','2026-12-22 20:00:01','Completed',99.00),
(1,2,'2026-12-23 09:15:00','2026-12-23 09:15:02','Completed',140.00),
(2,3,'2026-12-24 08:00:00','2026-12-24 08:00:01','InProgress',NULL),
(3,NULL,'2026-12-24 08:05:00',NULL,'Requested',NULL),
(4,NULL,'2026-12-24 08:06:00',NULL,'Cancelled',NULL);

INSERT INTO Rating (TripID, Stars, Comment) VALUES
(1,5,'Great ride'),(2,4,'Good'),(3,3,'Average'),(4,5,'Very polite'),(5,4,NULL),
(6,2,'Arrived late'),(7,5,'Clean car'),(8,4,'Smooth'),(9,5,NULL),(10,3,'Okay'),(11,4,'Nice');

INSERT INTO LocationPing (DriverID, Latitude, Longitude, RecordedAt)
WITH RECURSIVE seq AS (
  SELECT 0 AS n UNION ALL SELECT n + 1 FROM seq WHERE n < 249
)
SELECT (n % 10) + 1,
       44.400000 + (n % 10) * 0.005 + (n DIV 10) * 0.0002,
       26.050000 + (n % 10) * 0.005 + (n DIV 10) * 0.0002,
       TIMESTAMP('2026-12-24 08:00:00') + INTERVAL (n DIV 10) * 3 SECOND
FROM seq;

SELECT 'Rider' AS TableName, COUNT(*) AS TotalRows FROM Rider
UNION ALL SELECT 'Driver', COUNT(*) FROM Driver
UNION ALL SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL SELECT 'LocationPing', COUNT(*) FROM LocationPing
UNION ALL SELECT 'Trip', COUNT(*) FROM Trip
UNION ALL SELECT 'Rating', COUNT(*) FROM Rating;