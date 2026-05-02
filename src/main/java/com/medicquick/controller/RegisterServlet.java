package com.medicquick.controller;

import com.medicquick.dao.UserDAO;
import com.medicquick.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name     = req.getParameter("name");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirmPassword");
        String phone    = req.getParameter("phone");
        String address  = req.getParameter("address");

        // Validation
        if (isBlank(name) || isBlank(email) || isBlank(password)) {
            req.setAttribute("error", "Name, email and password are required.");
            forwardBack(req, resp, name, email, phone, address);
            return;
        }
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            forwardBack(req, resp, name, email, phone, address);
            return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            forwardBack(req, resp, name, email, phone, address);
            return;
        }
        if (userDAO.emailExists(email.trim())) {
            req.setAttribute("error", "An account with this email already exists.");
            forwardBack(req, resp, name, email, phone, address);
            return;
        }

        User user = new User();
        user.setName(name.trim());
        user.setEmail(email.trim().toLowerCase());
        user.setPassword(password);
        user.setPhone(phone);
        user.setAddress(address);

        if (userDAO.register(user)) {
            req.getSession().setAttribute("success", "Registration successful! Please log in.");
            resp.sendRedirect(req.getContextPath() + "/login");
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            forwardBack(req, resp, name, email, phone, address);
        }
    }

    private void forwardBack(HttpServletRequest req, HttpServletResponse resp,
                             String name, String email, String phone, String address)
            throws ServletException, IOException {
        req.setAttribute("name",    name);
        req.setAttribute("email",   email);
        req.setAttribute("phone",   phone);
        req.setAttribute("address", address);
        req.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(req, resp);
    }

    private boolean isBlank(String s) { return s == null || s.isBlank(); }
}
