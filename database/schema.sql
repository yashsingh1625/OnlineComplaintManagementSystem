DROP DATABASE IF EXISTS ocms_db;
CREATE DATABASE ocms_db;
USE ocms_db;

CREATE TABLE organizations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    type VARCHAR(80) NOT NULL,
    email VARCHAR(120),
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    organization_id INT,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('USER', 'STAFF', 'ADMIN') DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (organization_id) REFERENCES organizations(id)
);

CREATE TABLE complaint_categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    organization_id INT,
    name VARCHAR(100) NOT NULL,
    response_time VARCHAR(60) DEFAULT '3 working days',
    FOREIGN KEY (organization_id) REFERENCES organizations(id)
);

CREATE TABLE complaints (
    id INT PRIMARY KEY AUTO_INCREMENT,
    complaint_code VARCHAR(30) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    organization_id INT NOT NULL,
    category_id INT,
    assigned_to INT,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(150),
    contact_method ENUM('EMAIL', 'PHONE', 'BOTH') DEFAULT 'EMAIL',
    status ENUM('SUBMITTED', 'IN_REVIEW', 'ASSIGNED', 'IN_PROGRESS', 'RESOLVED', 'REJECTED') DEFAULT 'SUBMITTED',
    priority ENUM('LOW', 'MEDIUM', 'HIGH') DEFAULT 'MEDIUM',
    admin_remark TEXT,
    resolution_note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (organization_id) REFERENCES organizations(id),
    FOREIGN KEY (category_id) REFERENCES complaint_categories(id),
    FOREIGN KEY (assigned_to) REFERENCES users(id)
);

INSERT INTO organizations (name, type, email, phone, address)
VALUES
    ('Green Valley University', 'University', 'support@gvu.example', '9000000001', 'Academic Block, Campus Road'),
    ('MetroCare Hospital', 'Hospital', 'help@metrocare.example', '9000000002', 'Patient Support Wing'),
    ('Skyline Corporate Office', 'Company', 'admin@skyline.example', '9000000003', 'Tower 4, Business Park'),
    ('Urban Heights Society', 'Housing Society', 'office@urbanheights.example', '9000000004', 'Community Office'),
    ('City Public Services', 'Government Office', 'citizen@cityservices.example', '9000000005', 'Ward Service Center');

INSERT INTO complaint_categories (organization_id, name, response_time)
VALUES
    (1, 'Hostel Maintenance', '2 working days'),
    (1, 'Exam / Result Issue', '5 working days'),
    (1, 'Library Services', '3 working days'),
    (1, 'Campus Security', '24 hours'),
    (2, 'Appointment Delay', '24 hours'),
    (2, 'Billing Issue', '2 working days'),
    (2, 'Cleanliness', '12 hours'),
    (2, 'Pharmacy Service', '1 working day'),
    (3, 'IT Support', '1 working day'),
    (3, 'HR Request', '3 working days'),
    (3, 'Facility Maintenance', '2 working days'),
    (3, 'Transport Issue', '2 working days'),
    (4, 'Water Supply', '12 hours'),
    (4, 'Lift / Electrical', '24 hours'),
    (4, 'Parking Complaint', '2 working days'),
    (4, 'Security Concern', '24 hours'),
    (5, 'Road / Streetlight', '5 working days'),
    (5, 'Waste Collection', '2 working days'),
    (5, 'Public Document Service', '3 working days'),
    (5, 'Water Drainage', '3 working days');

INSERT INTO users (organization_id, name, email, password, role)
VALUES
    (1, 'System Admin', 'admin@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'ADMIN'),
    (1, 'Campus Resolver', 'campus.staff@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'STAFF'),
    (2, 'Hospital Resolver', 'hospital.staff@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'STAFF'),
    (3, 'Office Resolver', 'office.staff@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'STAFF'),
    (4, 'Society Resolver', 'society.staff@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'STAFF'),
    (5, 'City Resolver', 'city.staff@example.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'STAFF');
