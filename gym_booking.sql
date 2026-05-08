CREATE DATABASE gym_booking_db;

USE gym_booking_db;

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(100),
    instructor_name VARCHAR(100),
    class_time VARCHAR(50),
    spaces_available INT
);

INSERT INTO classes (class_name, instructor_name, class_time, spaces_available)
VALUES
('Yoga', 'Radiah', 'Monday 6PM', 12),
('Spin Class', 'Faiza', 'Tuesday 7PM', 8),
('Pilates', 'Tas', 'Wednesday 5PM', 10),
('Boxing', 'Sania', 'Thursday 6PM', 2),
('Running', 'Sami', 'Friday 11AM', 4),
('Dance', 'Humi', 'Saturday 5PM', 5);