USE parking_lot_tracker;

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

SHOW INDEX FROM cars;
SHOW INDEX FROM parkings;
SHOW INDEX FROM reservations;
SHOW FULL TABLES WHERE Table_type = 'VIEW';
SELECT * FROM vw_reservation_details;
SELECT * FROM vw_available_spots;
```[cite: 11]
