package com.workzen.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.workzen.model.User;
import com.workzen.service.WorkZenService;

@WebServlet(urlPatterns = { "/login", "/register", "/logout" })
public class AuthServlet extends HttpServlet {

    private WorkZenService service = new WorkZenService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String path = req.getServletPath();

        try {

            // LOGIN
            if ("/login".equals(path)) {

                User user = service.users.login(
                        req.getParameter("email"),
                        req.getParameter("password")
                );

                if (user == null) {
                    req.setAttribute("error", "Invalid email or password.");
                    req.getRequestDispatcher("/login.jsp").forward(req, res);
                    return;
                }

                HttpSession oldSession = req.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session = req.getSession(true);

                session.setAttribute("user", user);
                session.setAttribute("fullname", user.getFullName());
                session.setAttribute("role", user.getRole());

                res.sendRedirect(req.getContextPath() + "/workzen/dashboard");
            }

            // REGISTER
            else if ("/register".equals(path)) {

                User user = new User(
                        req.getParameter("fullName"),
                        req.getParameter("email"),
                        req.getParameter("password"),
                        "MEMBER",
                        req.getParameter("department")
                );

                service.register(user);

                res.sendRedirect(req.getContextPath() + "/login.jsp?registered=1");
            }

            // LOGOUT
            else {

                HttpSession session = req.getSession(false);

                if (session != null) {
                    session.invalidate();
                }

                res.sendRedirect(req.getContextPath() + "/login.jsp");
            }

        } catch (Exception e) {

            req.setAttribute("error", e.getMessage());

            String targetPage = "/register".equals(path)
                    ? "/register.jsp"
                    : "/login.jsp";

            req.getRequestDispatcher(targetPage).forward(req, res);
        }
    }
}
