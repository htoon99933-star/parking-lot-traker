USE parking_lot_tracker;

-- Indexes: create the three indexes
CREATE INDEX idx_cars_plate ON cars (Plate_Number);
CREATE INDEX idx_parkings_location ON parkings (Location);
CREATE INDEX idx_reservations_time ON reservations (Start_Time, End_Time);
-- View 1: show reservation details
CREATE VIEW vw_reservation_details AS
SELECT r.Reservation_ID,
       u.User_name,
       c.Plate_Number,
       c.Owner_Name,
       p.Location,
       r.Start_Time,
       r.End_Time
FROM reservations AS r
JOIN `user` AS u ON r.User_ID = u.User_ID
JOIN cars AS c ON r.Car_ID = c.Car_ID
JOIN parkings AS p ON r.Spot_ID = p.Spot_ID;
-- View 2: show available parking spots
CREATE VIEW vw_available_spots AS
SELECT Spot_ID, Location
FROM parkings
WHERE Availability = b'1';
-- Verify the indexes
SHOW INDEX FROM cars;
SHOW INDEX FROM parkings;
SHOW INDEX FROM reservations;
-- List the views
SHOW FULL TABLES WHERE Table_type = 'VIEW';
-- Display the view results
SELECT * FROM vw_reservation_details;
SELECT * FROM vw_available_spots;
```[cite: 31]

#### الملف الثاني:
* **اسم الملف:** `sql/04_triggers_and_tests.sql`
* **المحتوى (نفس محتوى ملف `triggers.sql`):**

```sql
USE parking_lot_tracker;

-- Test 1: Delete a reservation while another remains
START TRANSACTION;
SET @reservation_1 = (
    SELECT MIN(Reservation_ID)
    FROM reservations
    WHERE Spot_ID IS NOT NULL
    GROUP BY Spot_ID
    HAVING COUNT(*) > 1
    ORDER BY Spot_ID
    LIMIT 1
);

SET @spot_1 = (
    SELECT Spot_ID FROM reservations
    WHERE Reservation_ID = @reservation_1
);

DELETE FROM reservations WHERE Reservation_ID = @reservation_1;

SET @available_1 = (
    SELECT BIN(Availability) FROM parkings WHERE Spot_ID = @spot_1
);
SET @left_1 = (
    SELECT COUNT(*) FROM reservations WHERE Spot_ID = @spot_1
);

ROLLBACK;

-- Test 2: Delete the last reservation for a spot
START TRANSACTION;

SET @reservation_2 = (
    SELECT MIN(Reservation_ID)
    FROM reservations
    WHERE Spot_ID IS NOT NULL
    GROUP BY Spot_ID
    HAVING COUNT(*) = 1
    ORDER BY Spot_ID
    LIMIT 1
);

SET @spot_2 = (
    SELECT Spot_ID FROM reservations
    WHERE Reservation_ID = @reservation_2
);

DELETE FROM reservations WHERE Reservation_ID = @reservation_2;

SET @available_2 = (
    SELECT BIN(Availability) FROM parkings WHERE Spot_ID = @spot_2
);
SET @left_2 = (
    SELECT COUNT(*) FROM reservations WHERE Spot_ID = @spot_2
);

ROLLBACK;

-- Test 3: Delete a car with reservations
START TRANSACTION;

SET @car_id = NULL, @spot_3 = NULL;

SELECT r.Car_ID, r.Spot_ID INTO @car_id, @spot_3
FROM reservations AS r
JOIN cars AS c ON c.Car_ID = r.Car_ID
JOIN parkings AS p ON p.Spot_ID = r.Spot_ID
ORDER BY r.Reservation_ID
LIMIT 1;

SET @before_3 = (
    SELECT COUNT(*) FROM reservations WHERE Car_ID = @car_id
);

DELETE FROM cars WHERE Car_ID = @car_id;

SET @after_3 = (
    SELECT COUNT(*) FROM reservations WHERE Car_ID = @car_id
);
SET @available_3 = (
    SELECT BIN(Availability) FROM parkings WHERE Spot_ID = @spot_3
);
SET @left_3 = (
    SELECT COUNT(*) FROM reservations WHERE Spot_ID = @spot_3
);

ROLLBACK;

-- Test 4: Delete a user with reservations
START TRANSACTION;

SET @user_id = NULL, @spot_4 = NULL;

SELECT r.User_ID, r.Spot_ID INTO @user_id, @spot_4
FROM reservations AS r
JOIN `user` AS u ON u.User_ID = r.User_ID
JOIN parkings AS p ON p.Spot_ID = r.Spot_ID
ORDER BY r.Reservation_ID
LIMIT 1;

SET @before_4 = (
    SELECT COUNT(*) FROM reservations WHERE User_ID = @user_id
);

DELETE FROM `user` WHERE User_ID = @user_id;

SET @after_4 = (
    SELECT COUNT(*) FROM reservations WHERE User_ID = @user_id
);
SET @available_4 = (
    SELECT BIN(Availability) FROM parkings WHERE Spot_ID = @spot_4
);
SET @left_4 = (
    SELECT COUNT(*) FROM reservations WHERE Spot_ID = @spot_4
);

ROLLBACK;

-- Results for Tests 1 and 2
SELECT 'Test 1' AS Test,
       @spot_1 AS Spot_ID,
       @available_1 AS Availability,
       @left_1 AS Spot_Reservations_Left
UNION ALL
SELECT 'Test 2', @spot_2, @available_2, @left_2
ORDER BY Test;

-- Results for Tests 3 and 4
SELECT 'Test 3' AS Test,
       'Car' AS Deleted_Record,
       @car_id AS Deleted_ID,
       @before_3 AS Reservations_Before,
       @after_3 AS Linked_Reservations_Left,
       @spot_3 AS Spot_ID,
       @available_3 AS Availability,
       @left_3 AS Spot_Reservations_Left
UNION ALL
SELECT 'Test 4', 'User', @user_id, @before_4, @after_4,
       @spot_4, @available_4, @left_4
ORDER BY Test;
-- Show the trigger summary
SELECT TRIGGER_NAME AS `Trigger`,
       EVENT_OBJECT_TABLE AS `Table`,
       EVENT_MANIPULATION AS `Event`,
       ACTION_TIMING AS `Timing`
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'parking_lot_tracker'
ORDER BY TRIGGER_NAME;
```[cite: 32]

*(تأكدي فقط إنكِ داخل جذر المستودع `parking-lot-tracker` قبل الضغط على `+` عشان ما يتكرر مجلد `sql`)*

---

### 2. وش تسوين في ملف `README.md`؟

افتحي `README.md` في GitHub واضغطي على أيقونة التعديل (القلم)، واستبدلي محتواه بهذا النسخة المحدثة بالإنجليزية التي تعكس محتوى ملفات الـ SQL بدقة:

```markdown
# Parking Lot Tracker

Smart Parking & Real-Time Reservation Database System developed for the **Database Management Systems** course at **Shaqra University** (College of Computing & Information Technology).

## Overview
Parking Lot Tracker is a MySQL database-driven smart parking management system designed to track parking spot availability (`parkings`), manage vehicles (`cars`) and users (`user`), and handle parking spot reservations (`reservations`) while testing transactional behavior and trigger summaries.

## SQL Scripts Included
- **`sql/03_views_and_indexes.sql`:**
  - Creates indexes: `idx_cars_plate` on `cars(Plate_Number)`, `idx_parkings_location` on `parkings(Location)`, and `idx_reservations_time` on `reservations(Start_Time, End_Time)`.
  - Creates views: `vw_reservation_details` (joining `reservations`, `user`, `cars`, and `parkings`) and `vw_available_spots` (filtering available spots where `Availability = b'1'`).
  - Includes verification queries (`SHOW INDEX`, `SHOW FULL TABLES WHERE Table_type = 'VIEW'`, and `SELECT` queries on both views).
- **`sql/04_triggers_and_tests.sql`:**
  - Runs transactional test scenarios (`START TRANSACTION` / `ROLLBACK`) covering deleting a reservation while another remains, deleting the last reservation for a spot, deleting a car with reservations, and deleting a user with reservations.
  - Compares reservation counts and spot `Availability` before and after test deletions, and queries `INFORMATION_SCHEMA.TRIGGERS` for `parking_lot_tracker`.

## Repository Structure
```text
parking-lot-tracker/
├── README.md
└── sql/
    ├── 03_views_and_indexes.sql
    └── 04_triggers_and_tests.sql
