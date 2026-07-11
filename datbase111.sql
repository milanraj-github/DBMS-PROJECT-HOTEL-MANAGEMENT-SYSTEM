-- Create the database
CREATE DATABASE IF NOT EXISTS hotel_managementt;
USE hotel_managementt;
drop database hotel_managementt;

-- Create DEPARTMENT table first (referenced by EMPLOYEE)
CREATE TABLE DEPARTMENT (
    Dept_Number INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL
);

-- Create ROOM table
CREATE TABLE ROOM (
    Room_Number INT PRIMARY KEY,
    Availability BOOLEAN NOT NULL DEFAULT 1,
    Clean_Status VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Bed_Type VARCHAR(50) NOT NULL,
    Country VARCHAR(100) NOT NULL
);

-- Create EMPLOYEE table
CREATE TABLE EMPLOYEE (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(100) NOT NULL,
    Dept_Number INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    Address TEXT NOT NULL,
    FOREIGN KEY (Dept_Number) REFERENCES DEPARTMENT(Dept_Number)
);

-- Create FOOD table
CREATE TABLE FOOD (
    Food_ID INT PRIMARY KEY,
    Food_Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

-- Create CUSTOMER table
CREATE TABLE CUSTOMER (
    Customer_Number INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Room_Number INT,
    FOREIGN KEY (Room_Number) REFERENCES ROOM(Room_Number)
);

-- Create DRIVER table
CREATE TABLE DRIVER (
    Driver_ID INT PRIMARY KEY,
    Driver_Name VARCHAR(100) NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL
);

-- Create ORDERS table
CREATE TABLE ORDERS (
    Order_ID INT PRIMARY KEY,
    Customer_Number INT NOT NULL,
    Food_ID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (Customer_Number) REFERENCES CUSTOMER(Customer_Number),
    FOREIGN KEY (Food_ID) REFERENCES FOOD(Food_ID)
);

-- Create BOOKS table (for bookings)
CREATE TABLE BOOKS (
    Booking_ID INT PRIMARY KEY,
    Customer_Number INT NOT NULL,
    Room_Number INT NOT NULL,
    Check_In_Date DATE NOT NULL,
    Check_Out_Date DATE NOT NULL,
    FOREIGN KEY (Customer_Number) REFERENCES CUSTOMER(Customer_Number),
    FOREIGN KEY (Room_Number) REFERENCES ROOM(Room_Number)
);

-- Create MAIN table (for maintenance)
CREATE TABLE MAIN (
    Maintenance_ID INT PRIMARY KEY,
    Room_Number INT NOT NULL,
    Description TEXT NOT NULL,
    Date DATE NOT NULL,
    FOREIGN KEY (Room_Number) REFERENCES ROOM(Room_Number)
);

-- Create RECEPTIONIST table (for login)
CREATE TABLE RECEPTIONIST (
    Receptionist_ID INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Name VARCHAR(100),
    Phone_Number VARCHAR(15),
    Email VARCHAR(100)
);



-- Insert sample data for DEPARTMENT
INSERT INTO DEPARTMENT (Dept_Number, Dept_Name) VALUES
(1, 'Front Desk'),
(2, 'Housekeeping'),
(3, 'Food & Beverage'),
(4, 'Maintenance'),
(5, 'Security');

-- Insert sample data for RECEPTIONIST (for login testing)
INSERT INTO RECEPTIONIST (Username, Password, Name, Phone_Number, Email) VALUES
('admin', 'admin123', 'Administrator', '1234567890', 'admin@hotel.com'),
('receptionist1', 'password', 'John Doe', '9876543210', 'john@hotel.com');

-- Insert sample data for ROOM
INSERT INTO ROOM (Room_Number, Availability, Clean_Status, Price, Bed_Type, Country) VALUES
(101, 1, 'Clean', 150.00, 'Single', 'USA'),
(102, 1, 'Clean', 200.00, 'Double', 'USA'),
(103, 0, 'Cleaning', 250.00, 'Suite', 'USA'),
(201, 1, 'Clean', 180.00, 'Single', 'Canada'),
(202, 1, 'Clean', 220.00, 'Double', 'Canada');

-- Insert sample data for EMPLOYEE
INSERT INTO EMPLOYEE (Emp_ID, Emp_Name, Dept_Number, Phone_Number, Address) VALUES
(1001, 'Alice Johnson', 1, '555-0101', '123 Main St, City, State'),
(1002, 'Bob Smith', 2, '555-0102', '456 Oak Ave, City, State'),
(1003, 'Carol Davis', 3, '555-0103', '789 Pine Rd, City, State'),
(1004, 'David Wilson', 4, '555-0104', '321 Elm St, City, State');

-- Insert sample data for FOOD
INSERT INTO FOOD (Food_ID, Food_Name, Price) VALUES
(1, 'Continental Breakfast', 25.00),
(2, 'Club Sandwich', 15.00),
(3, 'Caesar Salad', 12.00),
(4, 'Grilled Chicken', 22.00),
(5, 'Pasta Alfredo', 18.00);

-- Insert sample data for CUSTOMER
INSERT INTO CUSTOMER (Customer_Number, Customer_Name, Gender, Room_Number) VALUES
(2001, 'Michael Brown', 'Male', 101),
(2002, 'Sarah Wilson', 'Female', 102),
(2003, 'James Taylor', 'Male', 201),
(2004, 'Emma Davis', 'Female', 202);

-- Insert sample data for DRIVER
INSERT INTO DRIVER (Driver_ID, Driver_Name, Phone_Number) VALUES
(3001, 'Tom Anderson', '555-0201'),
(3002, 'Lisa Garcia', '555-0202'),
(3003, 'Mark Rodriguez', '555-0203');

-- Insert sample data for ORDERS
INSERT INTO ORDERS (Order_ID, Customer_Number, Food_ID, Quantity) VALUES
(4001, 2001, 1, 2),
(4002, 2002, 2, 1),
(4003, 2003, 4, 1),
(4004, 2004, 5, 2);

-- Insert sample data for BOOKS
INSERT INTO BOOKS (Booking_ID, Customer_Number, Room_Number, Check_In_Date, Check_Out_Date) VALUES
(5001, 2001, 101, '2024-06-01', '2024-06-05'),
(5002, 2002, 102, '2024-06-02', '2024-06-07'),
(5003, 2003, 201, '2024-06-03', '2024-06-08'),
(5004, 2004, 202, '2024-06-04', '2024-06-10');

-- Insert sample data for MAIN (maintenance)
INSERT INTO MAIN (Maintenance_ID, Room_Number, Description, Date) VALUES
(6001, 103, 'Air conditioning repair', '2024-05-30'),
(6002, 101, 'Bathroom faucet replacement', '2024-05-28'),
(6003, 202, 'TV remote battery replacement', '2024-05-29');
INSERT INTO RECEPTIONIST (Username, Password, Name, Phone_Number, Email) VALUES('Sagar S','123456789','Sagar S','123456789','sagar@hotel.com');
