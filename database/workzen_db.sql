CREATE DATABASE IF NOT EXISTS workzen_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE workzen_db;
CREATE TABLE IF NOT EXISTS users(
 id INT AUTO_INCREMENT PRIMARY KEY, full_name VARCHAR(100) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE, password VARCHAR(255) NOT NULL,
 role ENUM('ADMIN','MEMBER') NOT NULL DEFAULT 'MEMBER',
 department VARCHAR(80), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS projects(
 id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL,
 description TEXT, status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
 due_date DATE NOT NULL, owner_id INT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_project_owner FOREIGN KEY(owner_id) REFERENCES users(id)
);
CREATE TABLE IF NOT EXISTS tasks(
 id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(150) NOT NULL,
 description TEXT, project_id INT NOT NULL, assigned_to INT NOT NULL,
 created_by INT NOT NULL, status ENUM('TODO','IN_PROGRESS','DONE') NOT NULL DEFAULT 'TODO',
 priority ENUM('LOW','MEDIUM','HIGH') NOT NULL DEFAULT 'MEDIUM',
 progress INT NOT NULL DEFAULT 0, due_date DATE NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_task_project FOREIGN KEY(project_id) REFERENCES projects(id),
 CONSTRAINT fk_task_assignee FOREIGN KEY(assigned_to) REFERENCES users(id),
 CONSTRAINT fk_task_creator FOREIGN KEY(created_by) REFERENCES users(id)
);
INSERT INTO users(full_name,email,password,role,department)
VALUES('WorkZen Admin','admin@workzen.com','Admin@123','ADMIN','Management')
ON DUPLICATE KEY UPDATE email=email;
