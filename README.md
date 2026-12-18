# 🚀 WorkZen – Team Task Management System

> A Java-based web application designed to organize team projects, manage tasks, assign responsibilities, and simplify collaboration between administrators and team members.

---

## 📌 About the Project

**WorkZen – Team Task Management System** is a web-based application developed to simplify task organization and project management within a team.

The application provides separate functionalities for **Admin** and **Team Members**, allowing administrators to create projects, manage tasks, assign work to employees, and organize team activities. Team members can log in, view their assigned tasks, and update their task status.

WorkZen is developed using **Java, Java Servlets, JSP, JDBC, MySQL, JSTL, HTML5, and CSS3**, following a layered application architecture.

The project is developed as an **Eclipse Dynamic Web Project** and deployed using **Apache Tomcat 9.0**.

## ✨ Features

- 🔐 User Registration, Login and Logout
- 👨‍💼 Separate Admin and Member Dashboards
- 📊 Dashboard with task statistics
- 📁 Project Creation and Management
- 📝 Task Creation and Management
- 👥 Assign Tasks to Team Members
- 📋 View Assigned Tasks
- 🔄 Update Task Status
- 🗑️ Delete Tasks (Admin)
- 👤 Team Member Directory
- 🎨 Modern and Responsive User Interface
- 🖼️ Custom WorkZen SVG Logo

## 👥 User Roles

### 🛠️ Admin

The Admin acts as the team manager and is responsible for organizing projects and managing team tasks.

**Admin Functionalities:**

- Admin login.
- Access the Admin Dashboard.
- View overall task statistics.
- Create and manage projects.
- Create new tasks.
- Assign tasks to registered team members.
- Select an existing project or enter a new project name while creating a task.
- View all tasks.
- Update task details.
- Delete tasks.
- View team member information.
- Manage team activities.

### 🙋 Member / Employee

Members are responsible for handling tasks assigned by the Admin.

**Member Functionalities:**

- Register a new account.
- Login using registered credentials.
- Access the Member Dashboard.
- View assigned tasks.
- Check task descriptions and priorities.
- Update task status.
- View task information.
- Logout from the application.

## 🔄 Application Workflow

1. **Admin Login:** The administrator logs into the application.
2. **Create Project:** The administrator creates a project.
3. **Create Tasks:** Tasks are created under existing projects or through a new project name.
4. **Assign Tasks:** The administrator assigns tasks to team members.
5. **Member Login:** Team members log in to their accounts.
6. **View Tasks:** Members view their assigned tasks.
7. **Update Status:** Members update the status of their assigned tasks.
8. **Task Management:** The administrator manages and organizes team tasks.

## 🛠️ Technology Stack

| Technology              | Purpose                       |
| ----------------------- | ----------------------------- |
| Java 21                 | Backend development           |
| Java Servlets           | Request handling              |
| JSP                     | Dynamic web pages             |
| JDBC                    | Database connectivity         |
| MySQL 8.x               | Database management           |
| JSTL 1.2                | JSP standard tag library      |
| HTML5                   | Frontend structure            |
| CSS3                    | Styling and responsive design |
| Apache Tomcat 9         | Web application server        |
| Eclipse IDE             | Development environment       |
| MySQL Connector/J 9.6.0 | MySQL database driver         |

## 🏗️ Project Architecture

WorkZen follows a layered MVC-style architecture.

| Layer            | Responsibility                                    |
| ---------------- | ------------------------------------------------- |
| Controller Layer | Handles HTTP requests and application navigation. |
| Service Layer    | Handles application-level business operations.    |
| DAO Layer        | Performs database operations using JDBC.          |
| Model Layer      | Represents users, projects, and tasks.            |
| Filter Layer     | Controls access to protected application pages.   |
| Utility Layer    | Provides database connection functionality.       |
| View Layer       | Displays dynamic pages using JSP and JSTL.        |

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

## 📂 Project Structure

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

## 🗄️ Database

**Database Name:** `workzen_db`

WorkZen uses MySQL to store user accounts, project information, and task details.

### Database Tables

| Table      | Description                                               |
| ---------- | --------------------------------------------------------- |
| `users`    | Stores administrator and team member details.             |
| `projects` | Stores project information and ownership details.         |
| `tasks`    | Stores task details, assignments, priorities, and status. |

### Task Status

| Status        | Description                      |
| ------------- | -------------------------------- |
| `TODO`        | Task has not been started.       |
| `IN_PROGRESS` | Task is currently being handled. |
| `DONE`        | Task has been completed.         |

### Task Priority

| Priority | Description     |
| -------- | --------------- |
| `LOW`    | Low priority    |
| `MEDIUM` | Normal priority |
| `HIGH`   | High priority   |

### SQL Files

- `workzen_db.sql` – Main database setup script.
- `workzen_extra.sql` – Alternative detailed development schema.

> **Note:** `workzen_extra.sql` drops and recreates WorkZen tables. Use it only when setting up a fresh development database where existing data can be deleted.

## ⚙️ Requirements

Install the following software before running the project:

- JDK 21
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 9.0
- MySQL Server 8.x
- MySQL Workbench

## 🚀 Installation and Setup

### 1. Clone or Download the Project

```bash
git clone <your-repository-url>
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

## 🔑 Default Admin Credentials

| Field    | Value               |
| -------- | ------------------- |
| Email    | `admin@workzen.com` |
| Password | `Admin@123`         |
| Role     | `ADMIN`             |

> ⚠️ These are demo credentials for local development and project evaluation. Change them before public deployment.

## 🌐 Application Routes

| Route                | Functionality       |
| -------------------- | ------------------- |
| `/login`             | User login          |
| `/register`          | Member registration |
| `/logout`            | User logout         |
| `/workzen/dashboard` | Dashboard           |
| `/workzen/tasks`     | Task management     |
| `/workzen/task-form` | Task creation       |
| `/workzen/projects`  | Project management  |
| `/workzen/team`      | Team directory      |

## 🎨 UI Highlights

- Modern gradient-based interface.
- Larger Inter-style typography.
- Custom WorkZen SVG logo.
- Improved page layouts.
- Responsive JSP/CSS interface.
- Updated task creation form.
- Support for selecting an existing project or entering a new project name.

## 🔒 Security Considerations

This project is intended for academic and demonstration purposes.

Recommended improvements before production deployment:

- Replace plain-text password storage with BCrypt password hashing.
- Move database credentials outside the source code.
- Implement CSRF protection.
- Strengthen server-side role and task-ownership authorization.
- Improve input validation.
- Configure secure session cookies and HTTPS.

**Never upload real database passwords or sensitive credentials to a public GitHub repository.**

## 🧪 Testing Checklist

- [ ] Database creation.
- [ ] Application deployment on Tomcat.
- [ ] Admin login.
- [ ] Member registration.
- [ ] Member login.
- [ ] Project creation.
- [ ] Task creation.
- [ ] Task assignment.
- [ ] Member task viewing.
- [ ] Task status updates.
- [ ] Admin task deletion.
- [ ] Dashboard display.
- [ ] Logout functionality.

## 🔮 Future Enhancements

- Email notifications for newly assigned tasks.
- Task deadline reminders.
- Advanced project reports.
- Employee performance analytics.
- Task search and filtering.
- File attachments.
- Activity history and audit logs.
- Enhanced role and permission management.

## 📚 Documentation

Project documentation and presentation files can be maintained in the `docs/` folder.

- `WorkZen_Project_Documentation.pdf`
- `WorkZen_Project_Documentation.docx`
- `WorkZen_Project_Presentation.pptx`

## 🎯 Conclusion

WorkZen – Team Task Management System provides an organized platform for managing team projects, assigning tasks, and coordinating employee activities.

The application demonstrates the practical use of Java web development technologies, including Servlets, JSP, JDBC, MySQL, session management, authentication filters, and layered architecture.

---

\<p align="center">

**💙 WorkZen – Team Task Management System**

*Organize Projects. Manage Tasks. Work Together.*

\</p>
