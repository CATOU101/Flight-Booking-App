CREATE DATABASE IF NOT EXISTS flight_booking_db;
USE flight_booking_db;

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    airline VARCHAR(100) NOT NULL,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    seats_available INT NOT NULL
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    flight_id INT NOT NULL,
    seats INT NOT NULL,
    booking_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'BOOKED',
    CONSTRAINT fk_bookings_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_bookings_flight FOREIGN KEY (flight_id) REFERENCES flights(flight_id) ON DELETE CASCADE
);

INSERT INTO flights (airline, source, destination, departure_time, arrival_time, price, seats_available) VALUES
('Air India', 'Chennai', 'Delhi', '2026-04-10 06:00:00', '2026-04-10 08:45:00', 5600.00, 35),
('IndiGo', 'Chennai', 'Delhi', '2026-04-10 14:00:00', '2026-04-10 16:50:00', 5200.00, 22),
('Vistara', 'Mumbai', 'Bengaluru', '2026-04-11 09:15:00', '2026-04-11 11:05:00', 4300.00, 18),
('SpiceJet', 'Hyderabad', 'Kolkata', '2026-04-12 18:30:00', '2026-04-12 20:35:00', 4800.00, 30);
