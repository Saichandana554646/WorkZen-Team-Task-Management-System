package com.workzen.controller;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.workzen.model.Project;
import com.workzen.model.Task;
import com.workzen.model.User;
import com.workzen.service.WorkZenService;

@WebServlet("/workzen/*")
public class WorkZenServlet extends HttpServlet {

    private WorkZenService service = new WorkZenService();

    // =========================
    // HANDLE GET REQUESTS
    // =========================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            User user = (User) req.getSession().getAttribute("user");

            boolean admin = "ADMIN".equals(user.getRole());

            String action = req.getPathInfo();

            if (action == null || "/".equals(action)) {
                action = "/dashboard";
            }

            req.setAttribute("users", service.users.all());
            req.setAttribute("projects", service.projects.all());

            // DASHBOARD
            if ("/dashboard".equals(action)) {

                req.setAttribute("todo", service.todo(user.getId(), admin));
                req.setAttribute("inProgress", service.progress(user.getId(), admin));
                req.setAttribute("done", service.done(user.getId(), admin));

                req.setAttribute("total",
                        service.todo(user.getId(), admin)
                        + service.progress(user.getId(), admin)
                        + service.done(user.getId(), admin));

                req.setAttribute("tasks", service.tasks(user.getId(), admin));

                view(req, res, "dashboard.jsp");
            }

            // TASKS PAGE
            else if ("/tasks".equals(action)) {

                req.setAttribute("tasks", service.tasks(user.getId(), admin));

                view(req, res, "tasks.jsp");
            }

            // TASK FORM
            else if ("/task-form".equals(action)) {

                view(req, res, "task-form.jsp");
            }

            // PROJECTS PAGE
            else if ("/projects".equals(action)) {

                view(req, res, "projects.jsp");
            }

            // TEAM PAGE
            else if ("/team".equals(action)) {

                view(req, res, "team.jsp");
            }

            // INVALID PAGE
            else {

                req.setAttribute("error", "Page not found.");

                view(req, res, "error.jsp");
            }

        } catch (Exception e) {

            getServletContext().log("WorkZen request failed", e);

            req.setAttribute("error", e.getMessage());

            view(req, res, "error.jsp");
        }
    }

    // =========================
    // HANDLE POST REQUESTS
    // =========================
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        try {
            User user = (User) req.getSession().getAttribute("user");

            boolean admin = "ADMIN".equals(user.getRole());

            String action = req.getParameter("action");

            // CREATE TASK
            if ("createTask".equals(action)) {

                if (!admin) {
                    throw new Exception("Only administrators can assign tasks.");
                }

                Task task = readTask(req, user.getId());

                task.setCreatedBy(user.getId());

                service.tasks.save(task);
            }

            // UPDATE TASK
            else if ("updateTask".equals(action)) {

                Task task = new Task();

                task.setId(Integer.parseInt(req.getParameter("id")));
                task.setAssignedTo(user.getId());
                task.setStatus(req.getParameter("status"));
                task.setProgress(Integer.parseInt(req.getParameter("progress")));

                if (admin) {
                    task = readTask(req, user.getId());
                    task.setId(Integer.parseInt(req.getParameter("id")));
                }

                service.tasks.update(task, admin);
            }

            // DELETE TASK
            else if ("deleteTask".equals(action)) {

                if (!admin) {
                    throw new Exception("Administrator access required.");
                }

                service.tasks.delete(Integer.parseInt(req.getParameter("id")));
            }

            // CREATE PROJECT
            else if ("createProject".equals(action)) {

                if (!admin) {
                    throw new Exception("Administrator access required.");
                }

                Project project = new Project();

                project.setName(req.getParameter("name"));
                project.setDescription(req.getParameter("description"));
                project.setStatus("ACTIVE");
                project.setDueDate(Date.valueOf(req.getParameter("dueDate")));
                project.setOwnerId(user.getId());

                service.projects.save(project);
            }

            // DELETE PROJECT
            else if ("deleteProject".equals(action)) {

                if (!admin) {
                    throw new Exception("Administrator access required.");
                }

                service.projects.delete(Integer.parseInt(req.getParameter("id")));
            }

            // REDIRECT AFTER SUCCESS
            String redirectPage =
                    ("createProject".equals(action) || "deleteProject".equals(action))
                    ? "projects"
                    : "tasks";

            res.sendRedirect(req.getContextPath() + "/workzen/" + redirectPage);

        } catch (Exception e) {

            req.getSession().setAttribute("flashError", e.getMessage());

            res.sendRedirect(req.getContextPath() + "/workzen/tasks");
        }
    }

    // =========================
    // READ TASK FORM DATA
    // The project may be chosen from existing ones or typed in as a new name.
    // =========================
    private Task readTask(HttpServletRequest req, int currentUserId) throws Exception {

        Task task = new Task();

        Date dueDate = Date.valueOf(req.getParameter("dueDate"));

        String title = req.getParameter("title");
        task.setTitle(title == null ? null : title.trim());
        task.setDescription(req.getParameter("description"));

        task.setProjectId(resolveProject(req, currentUserId, dueDate));
        task.setAssignedTo(Integer.parseInt(req.getParameter("assignedTo")));

        task.setPriority(req.getParameter("priority"));

        task.setStatus(
                req.getParameter("status") == null
                ? "TODO"
                : req.getParameter("status")
        );

        task.setProgress(
                req.getParameter("progress") == null
                ? 0
                : Integer.parseInt(req.getParameter("progress"))
        );

        task.setDueDate(dueDate);

        return task;
    }

    // =========================
    // RESOLVE PROJECT (FIND OR CREATE)
    // Uses an existing project when the name matches (case-insensitive);
    // otherwise creates a new project on the fly.
    // =========================
    private int resolveProject(HttpServletRequest req, int ownerId, Date dueDate) throws Exception {

        String name = req.getParameter("projectName");

        if (name == null || name.trim().isEmpty()) {
            String id = req.getParameter("projectId");
            if (id != null && !id.trim().isEmpty()) {
                return Integer.parseInt(id.trim());
            }
            throw new Exception("Please select an existing project or type a new project name.");
        }

        name = name.trim();

        if (name.length() > 150) {
            throw new Exception("Project name must be 150 characters or fewer.");
        }

        Project existing = service.projects.findByName(name);
        if (existing != null) {
            return existing.getId();
        }

        Project project = new Project();
        project.setName(name);
        project.setDescription("Created from the task form.");
        project.setStatus("ACTIVE");
        project.setDueDate(dueDate);
        project.setOwnerId(ownerId);

        return service.projects.saveAndGetId(project);
    }

    // =========================
    // FORWARD TO JSP VIEW
    // =========================
    private void view(HttpServletRequest req, HttpServletResponse res, String page)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Object error = session.getAttribute("flashError");

        if (error != null) {

            req.setAttribute("error", error);

            session.removeAttribute("flashError");
        }

        req.getRequestDispatcher("/WEB-INF/views/" + page).forward(req, res);
    }
}
