CREATE DATABASE RideSyncDB;
use RideSyncDB;
Show tables;
CREATE TABLE Vehicle(
  VehicleID INT AUTO_INCREMENT PRIMARY KEY,
  PlateNumber VARCHAR(20) NOT NULL UNIQUE,
  Model VARCHAR(50) NOT NULL
);

CREATE TABLE Rider(
  RiderID INT AUTO_INCREMENT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Phone VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Driver(
  DriverID  INT AUTO_INCREMENT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName  VARCHAR(50) NOT NULL,
  VehicleID INT,
  Status VARCHAR(20) NOT NULL DEFAULT 'Offline',
  CONSTRAINT fk_driver_vehicle FOREIGN KEY(VehicleID) REFERENCES Vehicle(VehicleID),
  CONSTRAINT chk_driver_status CHECK (Status IN ('Online','Offline','OnTrip'))
);

CREATE TABLE LocationPing(
    PingID BIGINT AUTO_INCREMENT PRIMARY KEY,
    DriverID INT NOT NULL,
    Latitute DECIMAL(9,6) NOT NULL,
    Longitute DECIMAL(9,6) NOT NULL,
    RecordedAt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_ping_driver FOREIGN KEY (DriverID) REFERENCES Driver(DriverID),
    INDEX idx_ping_driver_time (DriverID,RecordedAt)
);

CREATE TABLE Trip(
  TripID INT AUTO_INCREMENT PRIMARY KEY,
  RiderID INT NOT NULL,
  DriverID INT,
  RequestedAt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  MatchedAt DATETIME(6),
  Status VARCHAR(20) NOT NULL DEFAULT 'Requested',
  Fare DECIMAL(10,2),
  CONSTRAINT fk_trip_rider FOREIGN KEY(RiderID) REFERENCES Rider(RiderID),
  CONSTRAINT fk_trip_driver FOREIGN KEY(DriverID) REFERENCES Driver(DriverID),
  CONSTRAINT chk_trip_status CHECK (Status IN 
  ('Requested','Matched','Confirmed','InProgress','Completed','Cancelled'))
);

CREATE TABLE Rating(
  RatingID INT AUTO_INCREMENT PRIMARY KEY,
  TripID INT NOT NULL,
  Stars INT NOT NULL,
  Comment VARCHAR(200),
  CONSTRAINT fk_rating_trip FOREIGN KEY (TripID) REFERENCES Trip(TripID),
  CONSTRAINT chk_rating_stars CHECK (Stars BETWEEN 1 AND 5)
);



