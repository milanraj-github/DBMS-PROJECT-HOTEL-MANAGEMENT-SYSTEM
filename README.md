# Hotel Management System (DBMS Project)

A robust, full-stack **Hotel Management System** built with a **Node.js/Express** backend, **MySQL** database, and a responsive **HTML/CSS/JS** frontend. This application provides a comprehensive dashboard for receptionists and administrators to manage rooms, bookings, customers, employees, departments, food orders, drivers, and maintenance operations.

---

## 🚀 Features & Modules

The application is structured into several interconnected modules:

1. **Authentication & Authorization**: Secure receptionist login interface.
2. **Dashboard**: A central control panel providing quick navigation to all system features.
3. **Room Management**: Add, update, and view hotel rooms, room availability, bed types, pricing, cleaning status, and locations.
4. **Customer Management**: Register guests, assign them to rooms, and view guest records.
5. **Booking Management**: Book rooms for customers with specific check-in and check-out dates.
6. **Food & Dining (Orders)**: Manage hotel menus (food items) and place/track food orders for active guests.
7. **Employee & Department Management**: Organize hotel staff by assigning employees to specific departments (e.g., Front Desk, Housekeeping, Maintenance) with contact details.
8. **Driver/Transport Management**: Maintain a directory of drivers available for airport pick-ups or local transport.
9. **Maintenance Tracking**: Keep track of room repairs, servicing requests, descriptions of work, and dates.

---

## 🛠️ Tech Stack

- **Frontend**: HTML5, Vanilla CSS3 (custom layouts & sidebars), Vanilla JavaScript (fetching API data, interactive tables)
- **Backend**: Node.js, Express.js
- **Database**: MySQL (relational database management system)
- **Dependencies**: `mysql2`, `body-parser`, `cors`, `express`

---

## 📊 Database Schema (ER Relationship)

The database schema is defined in [datbase111.sql](file:///Users/sagars/.gemini/antigravity/scratch/DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-/datbase111.sql). Below is a visual representation of how the tables relate to each other:

```mermaid
erDiagram
    DEPARTMENT ||--o{ EMPLOYEE : employs
    ROOM ||--o{ CUSTOMER : hosts
    ROOM ||--o{ BOOKS : reserves
    ROOM ||--o{ MAIN : requires
    CUSTOMER ||--o{ BOOKS : books
    CUSTOMER ||--o{ ORDERS : orders
    FOOD ||--o{ ORDERS : included_in
    DRIVER {
        int Driver_ID PK
        string Driver_Name
        string Phone_Number
    }
    RECEPTIONIST {
        int Receptionist_ID PK
        string Username
        string Password
        string Name
        string Phone_Number
        string Email
    }
```

### Table Structure Overview

- **`DEPARTMENT`**: `Dept_Number` (PK), `Dept_Name`
- **`ROOM`**: `Room_Number` (PK), `Availability`, `Clean_Status`, `Price`, `Bed_Type`, `Country`
- **`EMPLOYEE`**: `Emp_ID` (PK), `Emp_Name`, `Dept_Number` (FK), `Phone_Number`, `Address`
- **`FOOD`**: `Food_ID` (PK), `Food_Name`, `Price`
- **`CUSTOMER`**: `Customer_Number` (PK), `Customer_Name`, `Gender`, `Room_Number` (FK)
- **`DRIVER`**: `Driver_ID` (PK), `Driver_Name`, `Phone_Number`
- **`ORDERS`**: `Order_ID` (PK), `Customer_Number` (FK), `Food_ID` (FK), `Quantity`
- **`BOOKS`**: `Booking_ID` (PK), `Customer_Number` (FK), `Room_Number` (FK), `Check_In_Date`, `Check_Out_Date`
- **`MAIN`**: `Maintenance_ID` (PK), `Room_Number` (FK), `Description`, `Date`
- **`RECEPTIONIST`**: `Receptionist_ID` (PK), `Username`, `Password`, `Name`, `Phone_Number`, `Email`

---

## ⚙️ Installation & Setup

Follow these steps to run the project locally:

### 1. Prerequisites
- **Node.js** (v14 or higher recommended)
- **MySQL Server** installed and running

### 2. Clone the Repository
```bash
git clone https://github.com/Sagarspoojary/DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-.git
cd DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-
```

### 3. Database Setup
1. Open your MySQL Command Line Client or any UI tool (e.g., MySQL Workbench, phpMyAdmin).
2. Execute the queries inside [datbase111.sql](file:///Users/sagars/.gemini/antigravity/scratch/DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-/datbase111.sql) to create the `hotel_managementt` database, define tables, and insert sample data.
   ```bash
   mysql -u root -p < datbase111.sql
   ```

### 4. Configuration
1. Open [server.js](file:///Users/sagars/.gemini/antigravity/scratch/DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-/server.js).
2. Modify the database connection credentials starting at line 11 to match your MySQL setup:
   ```javascript
   const db = mysql.createConnection({
       host: 'localhost',
       user: 'root',
       password: 'YOUR_MYSQL_PASSWORD', // Update with your MySQL password
       database: 'hotel_managementt'
   });
   ```

### 5. Install Dependencies
Install all the required npm packages:
```bash
npm install
```

### 6. Run the Application
Start the Node.js development server:
```bash
npm start
```
The server will start running on: `http://localhost:3000`

---

## 🔑 Default Credentials

For testing and evaluation, you can log in using the sample receptionist accounts pre-loaded in the database:

| Username | Password | Access Level |
| :--- | :--- | :--- |
| `admin` | `admin123` | Administrator |
| `receptionist1` | `password` | Receptionist |
| `Sagar S` | `123456789` | Developer/Tester |

---

## 📂 Project Structure

```
DBMS-PROJECT-HOTEL-MANAGEMENT-SYSTEM-/
├── datbase111.sql      # Database Schema and Initial Seed Data
├── package.json        # Node.js project manifest & scripts
├── server.js           # Express API Server & Database Connectivity
└── public/             # Frontend Assets
    ├── index.html      # Landing Page
    ├── login.html      # Login Form
    ├── dashboard.html  # Navigation Portal / Admin Panel
    ├── css/            # Custom Style Sheets (sidebar, forms, grids)
    │   ├── dashboard.css
    │   ├── form.css
    │   ├── front.css
    │   ├── global.css
    │   └── ...
    └── [forms & view tables].html # HTML views for adding and displaying records
```
