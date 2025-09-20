-- creating a database for Odongunyan Senior Grammar School(OSGS)--
CREATE DATABASE OSGS;
USE OSGS;
-- Stores information about students --
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,
    date_of_birth DATE NOT NULL,
    class_id INT NOT NULL,
    admission_number VARCHAR(20) UNIQUE NOT NULL,
    admission_date DATE NOT NULL,
    guardian_name VARCHAR(100),
    guardian_contact VARCHAR(20),
    FOREIGN KEY (class_id) REFERENCES Classes(class_id)
);
-- Represents different classes/arms (e.g., SS1A, SS1B) --
CREATE TABLE Classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(20) UNIQUE NOT NULL,
    form_teacher_id INT,
    FOREIGN KEY (form_teacher_id) REFERENCES Teachers(teacher_id)
);
-- Stores teacher details. --
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,
    phone_number VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,
    subject_specialization VARCHAR(50)
);
-- All subjects taught in the school. --
CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) UNIQUE NOT NULL,
    subject_code VARCHAR(10) UNIQUE NOT NULL
);
-- A teacher can teach multiple subjects, and a subject can be taught by multiple teachers --
CREATE TABLE Teacher_Subject (
    teacher_id INT,
    subject_id INT,
    PRIMARY KEY (teacher_id, subject_id),
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);
-- Tracks which students are enrolled in which subjects. --
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    academic_year VARCHAR(9) NOT NULL, -- e.g., 2024/2025
    term ENUM('First', 'Second', 'Third') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id),
    UNIQUE (student_id, subject_id, academic_year, term)
);
-- Table for result --
CREATE TABLE Results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    test_score DECIMAL(5,2) DEFAULT 0,
    exam_score DECIMAL(5,2) DEFAULT 0,
    total_score DECIMAL(5,2) GENERATED ALWAYS AS (test_score + exam_score) STORED,
    grade CHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);
-- Other staff members like admin, principal, cleaners, etc. --
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE
);
-- Tracks daily student attendance --
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    UNIQUE (student_id, date)
);
INSERT INTO Classes (class_name) VALUES
('SS1A'),
('SS1B'),
('SS2A'),
('SS3A');
INSERT INTO Teachers (first_name, last_name, gender, phone_number, email, hire_date, subject_specialization) VALUES
('John', 'Adeyemi', 'Male', '08011112222', 'john.adeyemi@school.ng', '2018-09-01', 'Mathematics'),
('Grace', 'Olawale', 'Female', '08033334444', 'grace.olawale@school.ng', '2020-01-15', 'English'),
('Samuel', 'Okoro', 'Male', '08055556666', 'samuel.okoro@school.ng', '2019-05-20', 'Biology');
INSERT INTO Students (first_name, last_name, gender, date_of_birth, class_id, admission_number, admission_date, guardian_name, guardian_contact) VALUES
('Mary', 'Johnson', 'Female', '2008-04-15', 1, 'ADM001', '2020-09-10', 'Mr Johnson', '08077778888'),
('David', 'Ibrahim', 'Male', '2007-06-22', 2, 'ADM002', '2019-09-12', 'Mrs Ibrahim', '08099990000'),
('Fatima', 'Lawal', 'Female', '2006-12-05', 4, 'ADM003', '2018-09-08', 'Mr Lawal', '08122223333');
INSERT INTO Subjects (subject_name, subject_code) VALUES
('Mathematics', 'MTH101'),
('English Language', 'ENG101'),
('Biology', 'BIO101'),
('Chemistry', 'CHE101');
INSERT INTO Teacher_Subject (teacher_id, subject_id) VALUES
(1, 1),  -- John teaches Mathematics
(2, 2),  -- Grace teaches English
(3, 3),  -- Samuel teaches Biology
(1, 4);  -- John also teaches Chemistry
INSERT INTO Enrollments (student_id, subject_id, academic_year, term) VALUES
(1, 1, '2024/2025', 'First'),  -- Mary takes Mathematics
(1, 2, '2024/2025', 'First'),  -- Mary takes English
(2, 1, '2024/2025', 'First'),  -- David takes Mathematics
(2, 3, '2024/2025', 'First'),  -- David takes Biology
(3, 4, '2024/2025', 'First');  -- Fatima takes Chemistry
INSERT INTO Results (enrollment_id, test_score, exam_score, grade) VALUES
(1, 15.00, 65.00, 'B'),
(2, 20.00, 70.00, 'A'),
(3, 10.00, 50.00, 'C'),
(4, 18.00, 60.00, 'B'),
(5, 12.00, 55.00, 'C');
INSERT INTO Staff (first_name, last_name, role, phone_number, email) VALUES
('Esther', 'Ogunleye', 'Principal', '08012121212', 'esther.ogunleye@school.ng'),
('Tunde', 'Bakare', 'Secretary', '08034343434', 'tunde.bakare@school.ng'),
('Helen', 'Abiola', 'Cleaner', '08056565656', 'helen.abiola@school.ng');
INSERT INTO Attendance (student_id, date, status) VALUES
(1, '2025-09-01', 'Present'),
(1, '2025-09-02', 'Absent'),
(2, '2025-09-01', 'Late'),
(3, '2025-09-01', 'Present');
