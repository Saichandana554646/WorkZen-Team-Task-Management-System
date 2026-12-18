-- ============================================================
-- WorkZen - Team Task Assignment and Progress Tracking System
-- Database script compatible with the supplied Java/JSP project
-- MySQL 8.x
-- ============================================================

CREATE DATABASE IF NOT EXISTS workzen_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE workzen_db;

-- Temporarily disable FK checks so this script can be re-run safely.
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- 1. USERS
-- Roles: ADMIN, MEMBER
-- ------------------------------------------------------------
CREATE TABLE users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    role        ENUM('ADMIN', 'MEMBER') NOT NULL DEFAULT 'MEMBER',
    department  VARCHAR(80) DEFAULT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. PROJECTS
-- ------------------------------------------------------------
CREATE TABLE projects (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    description TEXT,
    status      VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    due_date    DATE NOT NULL,
    owner_id    INT NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_project_owner
      FOREIGN KEY (owner_id) REFERENCES users(id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. TASKS
-- Status: TODO, IN_PROGRESS, DONE
-- Priority: LOW, MEDIUM, HIGH
-- Progress: 0 to 100
-- ------------------------------------------------------------
CREATE TABLE tasks (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(150) NOT NULL,
    description TEXT,
    project_id  INT NOT NULL,
    assigned_to INT NOT NULL,
    created_by  INT NOT NULL,
    status      ENUM('TODO', 'IN_PROGRESS', 'DONE') NOT NULL DEFAULT 'TODO',
    priority    ENUM('LOW', 'MEDIUM', 'HIGH') NOT NULL DEFAULT 'MEDIUM',
    progress    INT NOT NULL DEFAULT 0,
    due_date    DATE NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_task_progress CHECK (progress BETWEEN 0 AND 100),

    CONSTRAINT fk_task_project
      FOREIGN KEY (project_id) REFERENCES projects(id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT,

    CONSTRAINT fk_task_assignee
      FOREIGN KEY (assigned_to) REFERENCES users(id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT,

    CONSTRAINT fk_task_creator
      FOREIGN KEY (created_by) REFERENCES users(id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. INDEXES for common dashboard/list queries
-- ------------------------------------------------------------
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);

-- ------------------------------------------------------------
-- 5. DEFAULT ADMIN ACCOUNT
-- Matches the login credentials shown in the project README.
-- NOTE: This starter application currently compares passwords
-- as plain text. Use BCrypt hashing before production deployment.
-- ------------------------------------------------------------
INSERT INTO users (full_name, email, password, role, department)
VALUES (
    'WorkZen Admin',
    'admin@workzen.com',
    'Admin@123',
    'ADMIN',
    'Management'
);

-- ------------------------------------------------------------
-- 6. OPTIONAL SAMPLE MEMBER
-- You can register members through register.jsp instead.
-- Uncomment to create a sample member:
-- ------------------------------------------------------------
-- INSERT INTO users (full_name, email, password, role, department)
-- VALUES ('Alex Morgan', 'alex@workzen.com', 'Member@123', 'MEMBER', 'Development');

-- ------------------------------------------------------------
-- 7. OPTIONAL SAMPLE PROJECT AND TASK
-- Uncomment after creating the sample member above.
-- ------------------------------------------------------------
-- INSERT INTO projects (name, description, status, due_date, owner_id)
-- VALUES ('Website Redesign', 'Redesign the company website.', 'ACTIVE',
--         '2027-03-31',
--         (SELECT id FROM users WHERE email = 'admin@workzen.com'));

-- INSERT INTO tasks
-- (title, description, project_id, assigned_to, created_by,
--  status, priority, progress, due_date)
-- VALUES
-- ('Prepare wireframes', 'Create initial page wireframes.',
--  (SELECT id FROM projects WHERE name = 'Website Redesign' LIMIT 1),
--  (SELECT id FROM users WHERE email = 'alex@workzen.com'),
--  (SELECT id FROM users WHERE email = 'admin@workzen.com'),
--  'TODO', 'HIGH', 0, '2027-03-15');

-- ------------------------------------------------------------
-- 8. QUICK VERIFICATION QUERIES
-- ------------------------------------------------------------
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;

-- Dashboard totals (admin view)
SELECT
    COUNT(*) AS total_tasks,
    SUM(status = 'TODO') AS todo_tasks,
    SUM(status = 'IN_PROGRESS') AS in_progress_tasks,
    SUM(status = 'DONE') AS completed_tasks
FROM tasks;

-- Task list with project and assignee names
SELECT
    t.id,
    t.title,
    p.name AS project_name,
    u.full_name AS assignee_name,
    t.status,
    t.priority,
    t.progress,
    t.due_date
FROM tasks t
LEFT JOIN projects p ON p.id = t.project_id
LEFT JOIN users u ON u.id = t.assigned_to
ORDER BY t.created_at DESC;
