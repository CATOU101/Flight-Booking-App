USE flight_booking_db;

ALTER TABLE bookings
ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'BOOKED';

UPDATE bookings
SET status = 'BOOKED'
WHERE status IS NULL OR status = '';
