package com.medicquick.controller.admin;

import com.medicquick.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/user/*")
public class AdminUserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("users", userDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path  = req.getPathInfo();
        String idStr = req.getParameter("id");

        if ("/toggle".equals(path) && idStr != null && idStr.matches("\\d+")) {
            userDAO.toggleActive(Integer.parseInt(idStr));
            req.getSession().setAttribute("success", "User status updated.");
        }
        resp.sendRedirect(req.getContextPath() + "/admin/user/list");
    }
}
