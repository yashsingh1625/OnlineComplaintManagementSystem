# Online Complaint Management System (OCMS)

## Overview

The Online Complaint Management System (OCMS) is a web-based complaint management platform designed to streamline the process of registering, tracking, assigning, and resolving complaints within an organization.

The system supports multiple organization types including universities, colleges, hospitals, corporate offices, government departments, residential societies, hostels, and service organizations.

OCMS provides role-based access for users, staff members, and administrators, ensuring an organized and transparent complaint resolution workflow.

---

# Features

## User Module

* User Registration and Authentication
* Submit Complaints
* Track Complaint Status
* View Complaint History
* Receive Resolution Updates
* View Complaint Details

## Staff Module

* Staff Authentication
* View Assigned Complaints
* Update Complaint Progress
* Add Resolution Notes
* Mark Complaints as Resolved
* Reject Invalid Complaints

## Administrator Module

* Administrator Authentication
* View All Complaints
* Assign Complaints to Staff
* Add Administrative Remarks
* Monitor Complaint Progress
* Manage Complaint Workflow
* Create and Manage Staff Accounts

---

# Technology Stack

## Frontend

* HTML5
* CSS3
* JavaScript
* JSP (Java Server Pages)

## Backend

* Java 17
* Jakarta Servlets
* JDBC

## Database

* MySQL 8

## Build Tool

* Apache Maven

## Application Server

* Apache Tomcat 10

## Development Environment

* Visual Studio Code
* Git
* GitHub

## Deployment Environment

* AWS EC2
* Ubuntu Linux
* Apache Tomcat 10
* MySQL Server

---

# System Architecture

```text
Browser
   │
   ▼
JSP Views
   │
   ▼
Servlet Controllers
   │
   ▼
DAO Layer
   │
   ▼
MySQL Database
```

The project follows the MVC (Model-View-Controller) architectural pattern.

---

# Project Structure

```text
OnlineComplaintManagementSystem
│
├── database
│   ├── schema.sql
│   └── app-user.sql
│
├── src
│   └── main
│       ├── java
│       │   └── com.ocms
│       │       ├── controller
│       │       ├── dao
│       │       ├── model
│       │       └── util
│       │
│       └── webapp
│           ├── WEB-INF
│           │   └── views
│           │       ├── admin
│           │       ├── user
│           │       └── worker
│           │
│           ├── css
│           ├── js
│           └── assets
│
├── pom.xml
├── README.md
└── .gitignore
```

---

# Database Design

The system uses MySQL as the primary database.

## Main Tables

### organizations

Stores organization details.

### users

Stores:

* Users
* Staff Members
* Administrators

### complaint_categories

Stores complaint categories for each organization.

### complaints

Stores complaint information, status, assignments, and resolution details.

---

# Complaint Workflow

```text
User
 │
 ▼
Submit Complaint
 │
 ▼
Administrator Reviews Complaint
 │
 ▼
Complaint Assigned To Staff
 │
 ▼
Staff Processes Complaint
 │
 ▼
Status Updated
 │
 ▼
Complaint Resolved
```

---

# User Roles

## User

Can:

* Register
* Login
* Submit Complaints
* Track Complaints
* View Complaint History

---

## Staff

Can:

* Login
* View Assigned Complaints
* Update Complaint Status
* Add Resolution Notes

---

## Administrator

Can:

* Login
* View All Complaints
* Assign Complaints
* Create Staff Accounts
* Monitor Complaint Resolution

---

# Demo Credentials

## Administrator

Email:

```text
admin@example.com
```

Password:

```text
password
```

Role:

```text
ADMIN
```

---

## Staff Accounts

### Campus Staff

```text
Email: campus.staff@example.com
Password: password
```

### Hospital Staff

```text
Email: hospital.staff@example.com
Password: password
```

### Office Staff

```text
Email: office.staff@example.com
Password: password
```

### Society Staff

```text
Email: society.staff@example.com
Password: password
```

### City Staff

```text
Email: city.staff@example.com
Password: password
```

Role for all staff accounts:

```text
STAFF
```

---

# Local Setup

## Prerequisites

* Java JDK 17 or higher
* Apache Maven
* Apache Tomcat 10
* MySQL Server
* Git

---

## Clone Repository

```bash
git clone <repository-url>
cd OnlineComplaintManagementSystem
```

---

## Configure Database

Create database:

```sql
CREATE DATABASE ocms_db;
```

Import schema:

```bash
mysql -u root ocms_db < database/schema.sql
```

Create application database user:

```bash
mysql -u root < database/app-user.sql
```

---

## Configure Database Connection

Update:

```text
src/main/java/com/ocms/util/DBConnection.java
```

Example:

```java
private static final String URL = "jdbc:mysql://127.0.0.1:3306/ocms_db";
private static final String USERNAME = "ocms_user";
private static final String PASSWORD = "ocms_pass";
```

---

## Build Project

```bash
mvn clean package
```

Generated artifact:

```text
target/ocms.war
```

---

## Deploy On Tomcat

Copy WAR file to Tomcat:

```bash
cp target/ocms.war <TOMCAT_HOME>/webapps/
```

Start Tomcat and open:

```text
http://localhost:8080/ocms/
```

---

# AWS Deployment

## Deployment Environment

| Component | Version    |
| --------- | ---------- |
| Ubuntu    | 26.04 LTS  |
| Java      | OpenJDK 25 |
| Tomcat    | 10.x       |
| MySQL     | 8.x        |

---

## Build

```bash
mvn clean package
```

---

## Upload WAR

```bash
scp -i key.pem target/ocms.war ubuntu@SERVER_IP:/tmp/
```

---

## Deploy

```bash
sudo systemctl stop tomcat10

sudo rm -rf /var/lib/tomcat10/webapps/ocms
sudo rm -f /var/lib/tomcat10/webapps/ocms.war

sudo cp /tmp/ocms.war /var/lib/tomcat10/webapps/

sudo systemctl start tomcat10
```

---

# Verification

Check Tomcat:

```bash
sudo systemctl status tomcat10
```

Check MySQL:

```bash
sudo systemctl status mysql
```

Verify tables:

```sql
SHOW TABLES;
```

Expected:

```text
organizations
users
complaint_categories
complaints
```

---

# Future Enhancements

* Email Notifications
* SMS Notifications
* File Attachments
* REST APIs
* JWT Authentication
* Analytics Dashboard
* Mobile Application
* Docker Deployment
* CI/CD Pipeline
* HTTPS Support
* Nginx Reverse Proxy

---

# Security Improvements

Future production improvements include:

* BCrypt Password Hashing
* HTTPS Encryption
* Environment Variables
* CSRF Protection
* Secure Session Management
* Input Validation Enhancements

---

# Learning Outcomes

This project demonstrates practical experience with:

* Java Web Development
* JSP and Servlets
* JDBC Database Connectivity
* MVC Architecture
* Session Management
* Authentication and Authorization
* MySQL Database Design
* Maven Build Automation
* Apache Tomcat Deployment
* AWS EC2 Hosting
* Full Stack Application Development

---

# Project Status

Current Status:

✅ Development Completed

✅ Database Integrated

✅ AWS Deployment Completed

✅ Apache Tomcat Deployment Completed

✅ MySQL Integration Completed

✅ Complaint Workflow Implemented

---

# Author

**Yashashwi Singh**

Bachelor of Technology (Computer Science Engineering)

Academic Project – Online Complaint Management System (OCMS)

Year: 2026
