# 🚗🚙 Parking Lot Tracker

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-0284c7?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/System-Smart%20Parking-38bdf8?style=for-the-badge&color=0ea5e9" alt="Smart Parking">
  <img src="https://img.shields.io/badge/Course-Database%20Management%20Systems-0369a1?style=for-the-badge" alt="Course">
  <img src="https://img.shields.io/badge/University-Shaqra%20Univ-7dd3fc?style=for-the-badge&color=0284c7" alt="University">
</p>

> [!IMPORTANT]
> **🚙 Overview**
> Smart Parking & Real-Time Reservation Database System developed for the **Database Management Systems** course at **Shaqra University** (College of Computing & Information Technology).
>
> Parking Lot Tracker is a MySQL database-driven smart parking management system designed to track parking spot availability (`parkings`), manage vehicles (`cars`) and users (`user`), and handle parking spot reservations (`reservations`) while testing transactional behavior and trigger metadata.

---

## 🛠️ SQL Features Included

> [!NOTE]
> **⚡ Indexes**
> - 🚘 `idx_cars_plate` on `cars(Plate_Number)`
> - 🅿️ `idx_parkings_location` on `parkings(Location)`
> - ⏱️ `idx_reservations_time` on `reservations(Start_Time, End_Time)`

> [!TIP]
> **🌊 Views**
> - 🚗 `vw_reservation_details`: Joins `reservations`, `user`, `cars`, and `parkings` to display full reservation information.
> - 🚙 `vw_available_spots`: Lists currently available parking spots (`Availability = b'1'`).

> [!WARNING]
> **🧪 Transactional Tests & Verification**
> - 🚕 Tests deleting a reservation when another reservation remains on the same spot (`Test 1`).
> - 🚐 Tests deleting the last reservation for a spot (`Test 2`).
> - 🚗 Tests deleting a car with linked reservations (`Test 3`).
> - 🚙 Tests deleting a user with linked reservations (`Test 4`).
> - 🔍 Queries `INFORMATION_SCHEMA.TRIGGERS` to display trigger names, target tables, events, and timing.

---

## 📁 Project Structure

```text
parking-lot-tracker/
├── 📄 README.md
└── 📂 sql/
    └── 🗄️ parking_lot_tracker.sql
