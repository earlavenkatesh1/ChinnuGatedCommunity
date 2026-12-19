# 🏡 Chinnu Gated Community Management System

A Java-based web application designed to simplify and manage daily activities in a gated residential community. The system helps residents raise complaints and track their status, while administrators can manage residents and handle community complaints through a centralized dashboard.

## 📌 Project Overview

The **Chinnu Gated Community Management System** aims to digitize common residential community operations and reduce manual communication between residents and management.

The application provides role-based access for Residents, Owners, and Super Admins, with separate dashboards and functionalities based on their roles.

## 🚀 Features

### 👤 Resident Module
- Resident login and authentication.
- Submit complaints related to water supply, electricity, maintenance, cleanliness, and other issues.
- View personal complaint history.
- Track complaint status.
- View complaint resolution remarks.

### 🛠️ Owner Module
- View all registered residents.
- View complaints submitted by residents.
- Update complaint statuses.
- Monitor community complaints through a dashboard.
- View complaint statistics and recent complaints.

### 🔐 Super Admin Module
- Access a separate Super Admin dashboard.
- Manage resident and complaint information.
- Promote existing residents to Owners.
- Remove Owner privileges when required.
- Manage multiple Owners.

## 📊 Dashboard

The application provides dynamic dashboards with information such as:

- Total residents.
- Total complaints.
- Pending complaints.
- In-progress complaints.
- Resolved complaints.
- Recent complaints.

## 🔄 Complaint Management Workflow

Residents can submit complaints, and Owners or Super Admins can manage their status.

**Complaint Statuses:**
- `PENDING`
- `IN_PROGRESS`
- `RESOLVED`
- `CANCELLED`

## 🧑‍💻 Technologies Used

| Technology | Purpose |
|---|---|
| Java 21 | Backend programming |
| Jakarta Servlets | Request handling and application logic |
| JSP | Dynamic web pages |
| Hibernate ORM 7 | Database interaction |
| MySQL 8 | Database |
| HTML5 | Page structure |
| CSS3 | Styling and layouts |
| Apache Tomcat 10.1 | Web application server |
| Maven | Dependency and project management |
| Eclipse IDE | Development environment |

## 🏗️ Application Architecture

The application follows a layered architecture:

```text
Browser (JSP)
     |
     v
Servlets (Request Handling)
     |
     v
DAO Layer
     |
     v
Hibernate ORM
     |
     v
MySQL Database
```

### Project Layers

- **Entity Layer:** Represents database tables using Java classes.
- **DAO Layer:** Handles database operations using Hibernate.
- **Servlet Layer:** Processes HTTP requests and controls application flow.
- **JSP Layer:** Displays dynamic information to users.
- **Enum Layer:** Defines roles, complaint categories, and complaint statuses.

## 🗄️ Database

The application uses MySQL to store resident and complaint information.

Main entities:
- `Resident`
- `Complaint`

The Complaint entity has a Many-to-One relationship with Resident, allowing multiple complaints to belong to a single resident.

## ⚙️ Installation and Setup

### Prerequisites
- JDK 21
- MySQL 8
- Apache Tomcat 10.1
- Eclipse IDE
- Maven

### Steps

1. Clone the repository:

```bash
git clone https://github.com/earlavenkatesh1/ChinnuGatedCommunity.git
```

2. Open the project in Eclipse as an existing Maven project.

3. Create a MySQL database:

```sql
CREATE DATABASE chinnu_gated_community;
```

4. Configure your MySQL database credentials in `hibernate.cfg.xml`.

5. Update the Maven project and download dependencies.

6. Configure Apache Tomcat 10.1 in Eclipse.

7. Run the application on the Tomcat server.

8. Open the application in your browser:

```text
http://localhost:8080/ChinnuGatedCommunity
```

## 🔮 Future Enhancements

The following features are planned for future development:

- Email notifications for complaint updates.
- Forgot password and password reset functionality.
- Resident profile management.
- Complaint image attachments.
- Search, filtering, and pagination.
- Dashboard charts and reports.
- Improved authentication and security.

## 🎯 Project Objective

To build a simple, user-friendly, and centralized platform that improves communication between residents and community management while making complaint handling more transparent and efficient.

---

**Developed with Java, Servlets, JSP, Hibernate, and MySQL.**
