# 🚗 Vehicle Rental System – Database Design & SQL Queries

## 📌 Overview

The **Vehicle Rental System** is a simplified relational database project designed to manage users, vehicles, and bookings for a vehicle rental service.

This project focuses on **database design** and **SQL querying skills**, demonstrating how real-world rental systems manage relationships between customers, vehicles, and bookings.

---

## 🎯 Key Concepts Demonstrated

- Relational database design
- Entity-Relationship modeling  
  (One-to-Many and Many-to-One relationships)
- Primary keys and foreign keys
- ENUM data types for controlled values
- SQL queries using:
  - JOIN
  - EXISTS / NOT EXISTS
  - WHERE
  - GROUP BY
  - HAVING

---

## 🗄️ Database Design

### 1. Users Table

Stores information about system users.

**Features:**

- Supports two roles: Admin and Customer
- Ensures unique email for each user

**Key Columns:**

- user_id (Primary Key)
- name
- email (Unique)
- phone
- password
- role

---

### 2. Vehicles Table

Stores information about rentable vehicles.

**Features:**

- Supports multiple vehicle types: car, bike, truck
- Tracks availability status

**Key Columns:**

- vehicle_id (Primary Key)
- name
- type
- model
- registration_number (Unique)
- rental_price
- status (available, rented, maintenance)

---

### 3. Bookings Table

Stores booking records linking users and vehicles.

**Features:**

- Tracks booking duration and status
- Maintains relationships with users and vehicles

**Key Columns:**

- booking_id (Primary Key)
- user_id (Foreign Key → users.user_id)
- vehicle_id (Foreign Key → vehicles.vehicle_id)
- start_date
- end_date
- status (pending, confirmed, completed, cancelled)
- total_cost

---

## 🧠 SQL Queries & Solutions

### Query 1: JOIN

Retrieve booking information with customer name and vehicle name

```sql
SELECT
    b.booking_id,
    u.name AS customer_name,
    v.name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.status
FROM bookings AS b
INNER JOIN users AS u ON u.user_id = b.user_id
INNER JOIN vehicles AS v ON v.vehicle_id = b.vehicle_id;
```

**Explanation:**

- Combines data from bookings, users, and vehicles
- Uses INNER JOIN to fetch only valid linked records

---

### Query 2: NOT EXISTS

Find vehicles that have never been booked

```sql
SELECT *
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.vehicle_id = v.vehicle_id
);
```

**Explanation:**

- Uses NOT EXISTS to check booking absence
- Returns vehicles that were never rented

---

### Query 3: WHERE

Retrieve all available vehicles of a specific type (example: bike)

```sql
SELECT *
FROM vehicles
WHERE type = 'bike'
AND status = 'available';
```

**Explanation:**

- Filters vehicles by type and availability
- Returns only available vehicles

---

### Query 4: GROUP BY & HAVING

Find vehicles with more than 2 bookings

```sql
SELECT
    v.name AS vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM vehicles v
INNER JOIN bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY v.vehicle_id, v.name
HAVING COUNT(b.booking_id) > 2;
```

**Explanation:**

- Groups bookings by vehicle
- Uses HAVING to filter aggregated results

---

## ✅ Conclusion

This project demonstrates the ability to:

- Design a normalized relational database schema
- Define relationships using primary and foreign keys
- Apply ENUM data types for controlled values
- Write optimized SQL queries
- Solve real-world database problems using SQL
