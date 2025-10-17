-- ===================================================
--  Clinic Booking System Database
--  Author: Lucy Njoki Wambui
--  Description: SQL script for creating database tables
--  ===================================================

-- 1. Create the database
CREATE DATABASE clinic_booking_system;

-- 2. Use the database
USE clinic_booking_system;

-- 3. Create Patients table
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

-- 4. Create Doctors table
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE
);

-- 5. Create Appointments table
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason VARCHAR(255),
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Create Payments table
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE DEFAULT CURRENT_DATE,
    payment_method ENUM('Cash', 'Card', 'Insurance') DEFAULT 'Cash',
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 7. Sample data (optional)
INSERT INTO Patients (first_name, last_name, date_of_birth, phone, email, address)
VALUES ('John', 'Doe', '1990-04-15', '0700123456', 'john.doe@gmail.com', 'Nairobi');

INSERT INTO Doctors (first_name, last_name, specialization, phone, email)
VALUES ('Mary', 'Kamau', 'Dentist', '0711222333', 'mary.kamau@clinic.com');

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, reason, status)
VALUES (1, 1, '2025-10-20', '10:30:00', 'Dental Check-up', 'Scheduled');

INSERT INTO Payments (appointment_id, amount, payment_method)
VALUES (1, 3000.00, 'Cash');

-- End of Script
