# Parking Lot Tracker — Smart Parking & Real-Time Reservation Database System

A smart parking management and real-time reservation system developed as a **Database Management Systems** course project at **Shaqra University** (College of Computing & Information Technology). The system combines a relational **MySQL** database with a **Flask** web interface to track parking spot availability and manage reservations cleanly.

## Key Features
- **Real-Time Spot Tracking:** Displays total parking spots, available spots, and reserved spots dynamically based on database records.
- **Reservation Management:** Allows users to create new reservations and cancel existing ones with transaction handling (`COMMIT` / `ROLLBACK`).
- **Relational Integrity & Automation:** Uses foreign key `CASCADE` rules and MySQL triggers to keep spot availability aligned with reservation changes.
- **Reporting & Query Optimization:** Includes database views (`vw_reservation_details`, `vw_available_spots`) and indexes (`idx_cars_plate`, `idx_parkings_location`, `idx_reservations_time`).
- **Web Dashboard & Interface:** Built with Python (Flask), `mysql-connector-python`, HTML, and CSS over a Client-Server architecture.

## Database Schema Overview
The relational schema (`parking_lot_tracker`) consists of four core tables:
- `user`: Stores user accounts (`User_ID`, `User_name`, `Password`, `Role`).
- `cars`: Stores vehicle details (`Car_ID`, `Plate_Number`, `Owner_Name`).
- `parkings`: Stores parking spot information (`Spot_ID`, `Location`, `Availability`).
- `reservations`: Links users, cars, and parking spots (`Reservation_ID`, `Start_Time`, `End_Time`, `User_ID`, `Car_ID`, `Spot_ID`).

## Project Structure
```text
parking-lot-tracker/
├── backend/
├── database/
├── docs/
├── frontend/
├── .gitignore
├── requirements.txt
└── README.md
