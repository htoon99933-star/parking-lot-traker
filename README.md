# Parking Lot Tracker

Smart Parking & Real-Time Reservation Database System developed for the **Database Management Systems** course at **Shaqra University** (College of Computing & Information Technology).

## Overview
Parking Lot Tracker is a database-driven parking management system that tracks parking spot availability in real time and handles reservations using **MySQL** and a **Flask** web interface over a Client-Server architecture.

## Database Design & Features
- **Relational Schema (`parking_lot_tracker`):**
  - `user` (`User_ID`, `User_name`, `Password`, `Role`)
  - `cars` (`Car_ID`, `Plate_Number`, `Owner_Name`)
  - `parkings` (`Spot_ID`, `Location`, `Availability`)
  - `reservations` (`Reservation_ID`, `Start_Time`, `End_Time`, `User_ID`, `Car_ID`, `Spot_ID`)
- **Foreign Key Constraints:** `ON DELETE CASCADE` and `ON UPDATE CASCADE` on `reservations`.
- **Triggers:** Designed to respond to reservation inserts/deletes and pre-delete checks on cars and users (`trg_after_reservation_insert`, `trg_after_reservation_delete`, `trg_before_car_delete`, `trg_before_user_delete`).
- **Views:**
  - `vw_reservation_details`
  - `vw_available_spots`
- **Indexes:**
  - `idx_cars_plate` on `cars(Plate_Number)`
  - `idx_parkings_location` on `parkings(Location)`
  - `idx_reservations_time` on `reservations(Start_Time, End_Time)`

## Project Structure
```text
parking-lot-tracker/
├── .gitignore
├── README.md
├── requirements.txt
├── docs/
│   └── Parking lot tracker (3).pdf
└── sql/
    ├── 01_schema_and_cascade.sql
    ├── 02_seed_data.sql
    ├── 03_views_and_indexes.sql
    └── 04_triggers_and_tests.sql
└── app/
    └── app.py
