USE RideSyncDB;
START TRANSACTION;

-- UNIQUE Rider.Phone
INSERT INTO Rider (FirstName,LastName,Phone) VALUES ('Test','User','9999999999'); -- PASS
INSERT INTO Rider (FirstName,LastName,Phone) VALUES ('Test','Two','9999999999');  -- FAIL
-- UNIQUE Vehicle.PlateNumber
INSERT INTO Vehicle (PlateNumber,Model) VALUES ('B-999-TST','Test');              -- PASS
INSERT INTO Vehicle (PlateNumber,Model) VALUES ('B-999-TST','Test');              -- FAIL
-- DEFAULT Driver.Status
INSERT INTO Driver (FirstName,LastName) VALUES ('Def','Driver');                  -- PASS
SELECT Status FROM Driver WHERE FirstName='Def';                                  -- shows Offline
-- CHECK Driver.Status
INSERT INTO Driver (FirstName,LastName,Status) VALUES ('Ok','D','Online');        -- PASS
INSERT INTO Driver (FirstName,LastName,Status) VALUES ('Bad','D','Sleeping');     -- FAIL
-- FK Driver.VehicleID
INSERT INTO Driver (FirstName,LastName,VehicleID) VALUES ('Ok','V',1);            -- PASS
INSERT INTO Driver (FirstName,LastName,VehicleID) VALUES ('Bad','V',9999);        -- FAIL
-- FK LocationPing.DriverID
INSERT INTO LocationPing (DriverID,Latitude,Longitude) VALUES (1,44.4,26.1);      -- PASS
INSERT INTO LocationPing (DriverID,Latitude,Longitude) VALUES (9999,44.4,26.1);   -- FAIL
-- DEFAULT Trip.Status, FK Trip.RiderID and Trip.DriverID
INSERT INTO Trip (RiderID,DriverID) VALUES (1,1);                                 -- PASS
SELECT Status FROM Trip ORDER BY TripID DESC LIMIT 1;                             -- shows Requested
INSERT INTO Trip (RiderID) VALUES (9999);                                         -- FAIL
INSERT INTO Trip (RiderID,DriverID) VALUES (1,9999);                              -- FAIL
-- CHECK Trip.Status
INSERT INTO Trip (RiderID,Status) VALUES (1,'Cancelled');                         -- PASS
INSERT INTO Trip (RiderID,Status) VALUES (1,'Flying');                            -- FAIL
-- CHECK Rating.Stars and FK Rating.TripID
INSERT INTO Rating (TripID,Stars) VALUES (1,5);                                   -- PASS
INSERT INTO Rating (TripID,Stars) VALUES (1,6);                                   -- FAIL
INSERT INTO Rating (TripID,Stars) VALUES (9999,5);                                -- FAIL

ROLLBACK;