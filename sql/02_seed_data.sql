CREATE DATABASE IF NOT EXISTS parking_lot_tracker;
USE parking_lot_tracker;

CREATE TABLE IF NOT EXISTS user (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    User_name VARCHAR(50) NOT NULL,
    Password VARCHAR(100) NOT NULL,
    Role VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS cars (
    Car_ID INT PRIMARY KEY AUTO_INCREMENT,
    Plate_Number VARCHAR(20) NOT NULL,
    Owner_Name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS parkings (
    Spot_ID INT PRIMARY KEY AUTO_INCREMENT,
    Location VARCHAR(100) NOT NULL,
    Availability BIT(1) NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS reservations (
    Reservation_ID INT PRIMARY KEY AUTO_INCREMENT,
    Start_Time DATETIME NOT NULL,
    End_Time DATETIME NOT NULL,
    User_ID INT,
    Car_ID INT,
    Spot_ID INT,
    CONSTRAINT fk_res_user
        FOREIGN KEY (User_ID) REFERENCES user (User_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_res_car
        FOREIGN KEY (Car_ID) REFERENCES cars (Car_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_res_spot
        FOREIGN KEY (Spot_ID) REFERENCES parkings (Spot_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO user (User_ID, User_name, Password, Role) VALUES
(1, 'Nouran', 'adiu 265', 'admin'),
(2, 'Sara', 'laon094j', 'user'),
(3, 'Bushra', 'Fhkiv094', 'user'),
(4, 'Alanoud', 'bskoH987', 'admin'),
(5, 'Doha', 'hslofG23', 'user');

INSERT INTO cars (Car_ID, Plate_Number, Owner_Name) VALUES
(1, '1243-ABG', 'Ahmed Alotaibi'),
(2, '5678-DRS', 'Sara Alqahtani'),
(3, '9012-NMK', 'Fahad Alsobaihi'),
(4, 'SQT-3456', 'Mona Almutairi'),
(5, 'ALB-7890', 'Hind Alshammari');

INSERT INTO parkings (Spot_ID, Location, Availability) VALUES
(1, 'Riyadh_Olaya District', 1),
(2, 'Jeddah_Tahlia Street', 0),
(3, 'Dammam_King Fahd Road', 1),
(4, 'Riyadh_Soleimaniah', 0),
(5, 'Riyadh_Malaz', 1);

INSERT INTO reservations (Reservation_ID, Start_Time, End_Time, User_ID, Car_ID, Spot_ID) VALUES
(1, '2025-05-01 08:00:00', '2025-05-01 10:00:00', 2, 1, 1),
(2, '2025-05-01 09:00:00', '2025-05-01 11:00:00', 2, 2, 2),
(3, '2025-05-02 07:30:00', '2025-05-02 09:30:00', 3, 3, 3),
(4, '2025-05-02 10:00:00', '2025-05-02 12:00:00', 5, 4, 4),
(5, '2025-05-03 06:00:00', '2025-05-03 08:00:00', 5, 5, 5);

CREATE INDEX idx_cars_plate ON cars (Plate_Number);
CREATE INDEX idx_parkings_location ON parkings (Location);
CREATE INDEX idx_reservations_time ON reservations (Start_Time, End_Time);

CREATE OR REPLACE VIEW vw_reservation_details AS
SELECT
    r.Reservation_ID,
    u.User_name,
    c.Plate_Number,
    c.Owner_Name,
    p.Location,
    r.Start_Time,
    r.End_Time
FROM reservations AS r
JOIN user AS u ON r.User_ID = u.User_ID
JOIN cars AS c ON r.Car_ID = c.Car_ID
JOIN parkings AS p ON r.Spot_ID = p.Spot_ID;

CREATE OR REPLACE VIEW vw_available_spots AS
SELECT
    Spot_ID,
    Location
FROM parkings
WHERE Availability = b'1';

SELECT
    TRIGGER_NAME AS `Trigger`,
    EVENT_OBJECT_TABLE AS `Table`,
    EVENT_MANIPULATION AS `Event`,
    ACTION_TIMING AS `Timing`
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'parking_lot_tracker'
ORDER BY TRIGGER_NAME;
```[cite: 6, 8, 9, 10, 11, 15, 16, 19, 21]
