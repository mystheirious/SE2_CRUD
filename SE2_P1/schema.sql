CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    course VARCHAR(50),
    date_added DATETIME
);

INSERT INTO students (full_name, email, course, date_added) VALUES
('Mae Herrera', 'mh@gmail.com', 'BSCS', '2025-01-15 10:25:00'),
('Raji Paredes', 'rp@gmail.com', 'BSCS', '2025-01-16 12:00:00'),
('Jane Quin', 'jq@gmail.com', 'BSCS', '2025-01-19 08:30:00'),
('Fia De Leon', 'fdl@gmail.com', 'BSCS', '2025-01-20 09:15:00'),
('Rein Austria', 'ra@gmail.com', 'BSCS', '2025-01-20 14:45:00');

CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    status ENUM('Present', 'Absent', 'Late') DEFAULT 'Present',
    attendance_date DATE,
    remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

INSERT INTO attendance (student_id, status, attendance_date, remarks) VALUES
(1, 'Present', '2025-08-28', 'On time'),
(2, 'Absent', '2025-08-28', 'Sick'),
(3, 'Late', '2025-08-28', 'Traffic'),
(4, 'Present', '2025-08-28', 'On time'),
(5, 'Present', '2025-08-28', 'On time');