package com.medicquick.controller;

import com.medicquick.dao.CartDAO;
import com.medicquick.dao.UserDAO;
import com.medicquick.model.User;
import com.medicquick.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/profile/*")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req);
        req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/jsp/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getPathInfo();
        User user     = getUser(req);

        if ("/update".equals(action)) {
            String name    = req.getParameter("name");
            String phone   = req.getParameter("phone");
            String address = req.getParameter("address");

            if (name == null || name.isBlank()) {
                req.getSession().setAttribute("error", "Name is required.");
            } else {
                user.setName(name.trim());
                user.setPhone(phone);
                user.setAddress(address);
                if (userDAO.updateProfile(user)) {
                    req.getSession().setAttribute("user", user);
                    req.getSession().setAttribute("success", "Profile updated successfully.");
                } else {
                    req.getSession().setAttribute("error", "Update failed. Please try again.");
                }
            }

        } else if ("/password".equals(action)) {
            String current    = req.getParameter("currentPassword");
            String newPass    = req.getParameter("newPassword");
            String confirmNew = req.getParameter("confirmNewPassword");

            User fresh = userDAO.findById(user.getId());
            if (!PasswordUtil.verify(current, fresh.getPassword())) {
                req.getSession().setAttribute("error", "Current password is incorrect.");
            } else if (newPass == null || newPass.length() < 6) {
                req.getSession().setAttribute("error", "New password must be at least 6 characters.");
            } else if (!newPass.equals(confirmNew)) {
                req.getSession().setAttribute("error", "New passwords do not match.");
            } else {
                userDAO.changePassword(user.getId(), newPass);
                req.getSession().setAttribute("success", "Password changed successfully.");
            }
        }

        resp.sendRedirect(req.getContextPath() + "/profile/view");
    }

    private User getUser(HttpServletRequest req) {
        return (User) req.getSession(false).getAttribute("user");
    }
}
