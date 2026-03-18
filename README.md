# 🚆 Railway Database Management System

A web-based Railway Database Management System built using **PHP and PostgreSQL**.
This project allows passengers to log in, view ticket details, payment history, and ticket status, while providing an admin interface to execute and manage SQL queries.

---

## 📌 Features

### 👤 Passenger Module

* Login using Passenger ID and First Name
* View personal details
* View booked tickets with train information
* Check payment history
* Track ticket status (Confirmed / RAC / Waiting)

### 🛠️ Admin Module

* Secure admin login
* Execute SQL queries (SELECT, INSERT, UPDATE, DELETE only)
* Display query results in a structured table
* Manage and analyze database records

---

## 🗄️ Database Overview

The system uses a **PostgreSQL relational database** with the following tables:

* Passenger
* Train
* Ticket
* Payment
* Station
* Ticket_Status
* Travels_In
* Books_Cancels
* Shows

Relationships are maintained using **primary keys and foreign keys**.

---

## 🧩 Technologies Used

* **Frontend:** HTML, CSS
* **Backend:** PHP
* **Database:** PostgreSQL
* **Server:** Apache (XAMPP / WAMP / Localhost)

---

## 📂 Project Structure

```
├── index.php          # Login page
├── dashboard.php      # Passenger dashboard
├── admin.php          # Admin SQL panel
├── logout.php         # Logout functionality
├── miniProject.sql    # Database schema and sample data
```

---

## 🔐 Authentication

### Passenger Login

* Passenger ID
* First Name

### Admin Login

```
ID: admin
Name: admin
```

---

## ⚙️ Setup Instructions

1. Install **XAMPP/WAMP** or any local server
2. Install **PostgreSQL**
3. Import the database:

   * Open PostgreSQL
   * Run `miniProject.sql`
4. Update database connection in PHP files if needed:

   ```
   host=localhost
   port=5432
   dbname=pro
   user=postgres
   password=password
   ```
5. Place project folder in `htdocs` (XAMPP)
6. Start Apache server
7. Open browser and go to:

   ```
   http://localhost/index.php
   ```

---

## 📊 Sample Functionalities

* View tickets with train details
* Track ticket status (Confirmed / RAC / Waiting)
* View payment history
* Execute SQL queries via admin panel

---

## 🎯 Project Objective

This project demonstrates:

* Database design and normalization
* SQL queries and relational operations
* Backend integration using PHP
* Session-based authentication
* Role-based access control (Admin & Passenger)

---

## ⚠️ Note

* This is an academic mini-project
* Not intended for production use
* Basic input validation is implemented

---

## 👨‍💻 Author

Developed as a **Database Management System mini project**.
