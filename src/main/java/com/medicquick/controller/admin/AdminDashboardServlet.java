package com.medicquick.controller.admin;

import com.medicquick.dao.MedicineDAO;
import com.medicquick.dao.OrderDAO;
import com.medicquick.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final UserDAO     userDAO     = new UserDAO();
    private final MedicineDAO medicineDAO = new MedicineDAO();
    private final OrderDAO    orderDAO    = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("totalUsers",     userDAO.countAll());
        req.setAttribute("totalMedicines", medicineDAO.countAll());
        req.setAttribute("totalOrders",    orderDAO.countAll());
        req.setAttribute("totalRevenue",   orderDAO.totalRevenue());
        req.setAttribute("recentOrders",   orderDAO.findAll().stream().limit(10).toList());
        req.setAttribute("lowStockItems",  medicineDAO.findLowStock());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
