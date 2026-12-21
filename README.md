# 🚀 WorkZen – Team Task Management System

A Java-based web application designed to organize team projects, manage tasks, assign responsibilities, and simplify collaboration between administrators and team members.

<img width="1493" height="544" alt="i" src="https://github.com/user-attachments/assets/ed603946-7244-4259-a5cd-2c594b7e2b10" />

---

## 📑 Table of Contents

1. [About the Project](#1--about-the-project)
2. [Features](#2--features)
3. [User Roles](#3--user-roles)
4. [Application Workflow](#4--application-workflow)
5. [Technology Stack](#5--technology-stack)
6. [Project Architecture](#6--project-architecture)
7. [Project Structure](#7--project-structure)
8. [Database](#8--database)
9. [Requirements](#9--requirements)
10. [Installation and Setup](#10--installation-and-setup)
11. [Default Admin Credentials](#11--default-admin-credentials)
12. [Application Routes](#12--application-routes)
13. [UI Highlights](#13--ui-highlights)
14. [Security Considerations](#14--security-considerations)
15. [Future Enhancements](#15--future-enhancements)
16. [Documentation](#16--documentation)
17. [Conclusion](#17--conclusion)
18. [Presented By](#presented-by)

---

## 1. 📌 About the Project

**WorkZen – Team Task Management System** is a web-based application developed to simplify task organization and project management within a team.

The application provides separate functionalities for **Admin** and **Team Members**, allowing administrators to create projects, manage tasks, assign work to employees, and organize team activities. Team members can log in, view their assigned tasks, and update their task status.

WorkZen is developed using **Java, Java Servlets, JSP, JDBC, MySQL, JSTL, HTML5, and CSS3**, following a layered application architecture.

The project is developed as an **Eclipse Dynamic Web Project** and deployed using **Apache Tomcat 9.0**.

## 2. ✨ Features

<img width="1344" height="756" alt="image" src="https://github.com/user-attachments/assets/9b89d4ef-d658-45e6-8cd7-5e65ca2b1d0e" />

## 3. 👥 User Roles

### 🛠️ Admin

The Admin acts as the team manager and is responsible for organizing projects and managing team tasks.

**Admin Functionalities:**

<img width="1344" height="756" alt="image" src="https://github.com/user-attachments/assets/ac7d38e8-e908-4e78-b5e7-d05e95bda73a" />

### 🙋 Member / Employee

Members are responsible for handling tasks assigned by the Admin.

**Member Functionalities:**

<img width="1344" height="756" alt="image" src="https://github.com/user-attachments/assets/1ee0e707-874d-4079-a7e8-06eb7da43778" />

## 4. 🔄 Application Workflow

1. **Admin Login:** The administrator logs into the application.
2. **Create Project:** The administrator creates a project.
3. **Create Tasks:** Tasks are created under existing projects or through a new project name.
4. **Assign Tasks:** The administrator assigns tasks to team members.
5. **Member Login:** Team members log in to their accounts.
6. **View Tasks:** Members view their assigned tasks.
7. **Update Status:** Members update the status of their assigned tasks.
8. **Task Management:** The administrator manages and organizes team tasks.

## 5. 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Backend development |
| Java Servlets | Request handling |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| MySQL 8.x | Database management |
| JSTL 1.2 | JSP standard tag library |
| HTML5 | Frontend structure |
| CSS3 | Styling and responsive design |
| Apache Tomcat 9 | Web application server |
| Eclipse IDE | Development environment |
| MySQL Connector/J 9.6.0 | MySQL database driver |

## 6. 🏗️ Project Architecture

<img width="1344" height="756" alt="image" src="https://github.com/user-attachments/assets/1087beaa-875c-461a-8b1d-0d01086f541c" />

### Application Flow

```text
             USER / WEB BROWSER
                     |
                     v
           AUTHENTICATION FILTER
                     |
                     v
              CONTROLLER LAYER
                     |
                     v
                SERVICE LAYER
                     |
                     v
                  DAO LAYER
                     |
                     v
              JDBC CONNECTION
                     |
                     v
              MYSQL DATABASE
                     |
                     v
                 JSP VIEWS
                     |
                     v
              USER INTERFACE
```

## 7. 📂 Project Structure

```text
WorkZen-Team-Task-Management-System/
│
├── database/
│   ├── workzen_db.sql
│   └── workzen_extra.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── workzen/
│       │           │
│       │           ├── controller/
│       │           │   ├── AuthServlet.java
│       │           │   └── WorkZenServlet.java
│       │           │
│       │           ├── dao/
│       │           │   ├── UserDao.java
│       │           │   ├── ProjectDao.java
│       │           │   └── TaskDao.java
│       │           │
│       │           ├── filter/
│       │           │   └── AuthenticationFilter.java
│       │           │
│       │           ├── model/
│       │           │   ├── User.java
│       │           │   ├── Project.java
│       │           │   └── Task.java
│       │           │
│       │           ├── service/
│       │           │   └── WorkZenService.java
│       │           │
│       │           └── util/
│       │               └── DBConnection.java
│       │
│       └── webapp/
│           │
│           ├── css/
│           │   └── style.css
│           │
│           ├── images/
│           │   └── logo.svg
│           │
│           ├── WEB-INF/
│           │   ├── views/
│           │   ├── lib/
│           │   │   ├── mysql-connector-j-9.6.0.jar
│           │   │   └── jstl-1.2.jar
│           │   └── web.xml
│           │
│           ├── index.jsp
│           ├── login.jsp
│           └── register.jsp
│
├── docs/
│
├── .project
├── .classpath
└── README.md
```

## 8. 🗄️ Database

**Database Name:** `workzen_db`

WorkZen uses MySQL to store user accounts, project information, and task details.

### Database Tables

| Table | Description |
|---|---|
| `users` | Stores administrator and team member details. |
| `projects` | Stores project information and ownership details. |
| `tasks` | Stores task details, assignments, priorities, and status. |

### Task Status

| Status | Description |
|---|---|
| `TODO` | Task has not been started. |
| `IN_PROGRESS` | Task is currently being handled. |
| `DONE` | Task has been completed. |

### Task Priority

| Priority | Description |
|---|---|
| `LOW` | Low priority |
| `MEDIUM` | Normal priority |
| `HIGH` | High priority |

### SQL Files

- `workzen_db.sql` – Main database setup script.
- `workzen_extra.sql` – Alternative detailed development schema.

> **Note:** `workzen_extra.sql` drops and recreates WorkZen tables. Use it only when setting up a fresh development database where existing data can be deleted.

## 9. ⚙️ Requirements

Install the following software before running the project:

- JDK 21
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 9.0
- MySQL Server 8.x
- MySQL Workbench

## 10. 🚀 Installation and Setup

### 1. Clone or Download the Project

```bash
git clone https://github.com/Saichandana554646/WorkZen-Team-Task-Management-System.git
```

Alternatively, download and extract the project ZIP file.

### 2. Create the Database

1. Open MySQL Workbench.
2. Connect to your MySQL server.
3. Open `database/workzen_db.sql`.
4. Execute the SQL script.
5. Verify that the `workzen_db` database is created.

### 3. Configure Database Connection

Open:

```text
src/main/java/com/workzen/util/DBConnection.java
```

Update your local MySQL connection details:

```java
private static final String URL =
    "jdbc:mysql://localhost:3306/workzen_db?useSSL=false&serverTimezone=UTC";

private static final String USER = "your_mysql_username";

private static final String PASSWORD = "your_mysql_password";
```

Replace the username and password with your local MySQL credentials.

### 4. Import into Eclipse

1. Open Eclipse IDE.
2. Select `File → Import`.
3. Choose `General → Existing Projects into Workspace`.
4. Browse to the extracted WorkZen project folder.
5. Click `Finish`.

### 5. Configure Project Facets

Open:

`Project → Properties → Project Facets`

Configure:

- Java: 21
- Dynamic Web Module: 4.0
- Target Runtime: Apache Tomcat 9

### 6. Verify Required Libraries

Open:

`Project → Properties → Java Build Path → Libraries`

Verify that these JAR files are available:

- `mysql-connector-j-9.6.0.jar`
- `jstl-1.2.jar`

Both libraries are included in:

`src/main/webapp/WEB-INF/lib/`

### 7. Run the Application

1. Right-click the project.
2. Select `Run As → Run on Server`.
3. Choose Apache Tomcat 9.
4. Start the server.
5. Open the application in your browser.

**Application URL:**

```text
http://localhost:8080/WorkZen-Team-Task-Assignment-System/
```

If your Eclipse context root is different, use the configured context root.

## 11. 🔑 Default Admin Credentials

| Field | Value |
|---|---|
| Email | `admin@workzen.com` |
| Password | `Admin@123` |
| Role | `ADMIN` |

> ⚠️ These are demo credentials for local development and project evaluation. Change them before public deployment.

## 12. 🌐 Application Routes

| Route | Functionality |
|---|---|
| `/login` | User login |
| `/register` | Member registration |
| `/logout` | User logout |
| `/workzen/dashboard` | Dashboard |
| `/workzen/tasks` | Task management |
| `/workzen/task-form` | Task creation |
| `/workzen/projects` | Project management |
| `/workzen/team` | Team directory |

## 13. 🎨 UI Highlights

- Modern gradient-based interface.
- Larger Inter-style typography.
- Custom WorkZen SVG logo.
- Improved page layouts.
- Responsive JSP/CSS interface.
- Updated task creation form.
- Support for selecting an existing project or entering a new project name.

## 14. 🔒 Security Considerations

This project is intended for academic and demonstration purposes.

Recommended improvements before production deployment:

- Replace plain-text password storage with BCrypt password hashing.
- Move database credentials outside the source code.
- Implement CSRF protection.
- Strengthen server-side role and task-ownership authorization.
- Improve input validation.
- Configure secure session cookies and HTTPS.

**Never upload real database passwords or sensitive credentials to a public GitHub repository.**

## 15. 🔮 Future Enhancements

- Email notifications for newly assigned tasks.
- Task deadline reminders.
- Advanced project reports.
- Employee performance analytics.
- Task search and filtering.
- File attachments.
- Activity history and audit logs.
- Enhanced role and permission management.

## 16. 📚 Documentation

Project documentation and presentation files can be maintained in the `docs/` folder.

- [WorkZen_Project_Documentation.pdf](https://drive.google.com/file/d/1DORseqxDV-bsoygdoLCyalX8_1JfkxdJ/view?usp=sharing)
- [WorkZen_Project_Documentation.doc](https://docs.google.com/document/d/1DsVmULYejiY4wfluOyiJMaJd1o-c213H/edit?usp=sharing&ouid=111061495740602677416&rtpof=true&sd=true)
- [WorkZen_Project_Presentation.pptx](https://docs.google.com/presentation/d/1vgj1fDD52141ff2PMWJNw_P2g_qE8lJe/edit?usp=sharing&ouid=111061495740602677416&rtpof=true&sd=true)

## 17. 🎯 Conclusion

WorkZen – Team Task Management System provides an organized platform for managing team projects, assigning tasks, and coordinating employee activities.

The application demonstrates the practical use of Java web development technologies, including Servlets, JSP, JDBC, MySQL, session management, authentication filters, and layered architecture.

## **Presented By**

Sai Chandana Atiketi

B.Tech in Computer Science and Engineering

- GitHub: [Saichandana554646](https://github.com/Saichandana554646)
- LinkedIn: [Sai Chandana Atiketi](https://www.linkedin.com/in/sai-chandana-atiketi-687735294/)

*Developed as an Advanced Java and MySQL database connectivity project to demonstrate practical application development and database integration.*
